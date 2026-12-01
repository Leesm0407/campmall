package my.ai;

import java.io.IOException;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.Duration;

import com.google.gson.JsonObject;
import com.google.gson.JsonParser;

// 수업 예제 my.ai.OllamaClient 방식 - Ollama(/api/generate)에 프롬프트를 보내고 답변 글을 받는다
// OllamaRecommend(고객 AI 장비 추천)에서 사용
//
// Ollama 주소는 아래 순서로 자동 선택한다 (팀원 PC마다 코드를 고칠 필요 없음)
//   1) 환경변수(또는 -D 옵션) OLLAMA_URL 이 있으면 그 주소
//   2) 학교망: GPU 서버에 직접 접속 (220.149.119.234:31434)
//   3) 교수님 방식: kubectl -n default port-forward svc/ollama 11435:11434 → localhost:11435
//   4) 학교 밖: SSH 터널 (바탕화면 gpu-lab-tunnel.bat 실행) → localhost:31434
//   5) 내 PC에 Ollama를 직접 설치한 경우 → localhost:11434
public class OllamaClient {

    private static final String SCHOOL_HOST = "220.149.119.234";
    private static final int SCHOOL_PORT = 31434;
    private static final int PORT_FORWARD_PORT = 11435;
    private static final int TUNNEL_PORT = 31434;
    private static final int LOCAL_OLLAMA_PORT = 11434;

    static final String MODEL = setting("OLLAMA_MODEL", "gemma3:12b");

    private final HttpClient client = HttpClient.newBuilder()
            .connectTimeout(Duration.ofSeconds(10))
            .build();

    // 접속할 Ollama 주소 (끝에 /api/generate 를 붙여 쓴다)
    static String baseUrl() throws IOException {
        String url = setting("OLLAMA_URL", null);
        if (url != null) return url;

        if (isOpen(SCHOOL_HOST, SCHOOL_PORT, 1500))
            return "http://" + SCHOOL_HOST + ":" + SCHOOL_PORT;
        if (isOpen("localhost", PORT_FORWARD_PORT, 500))
            return "http://localhost:" + PORT_FORWARD_PORT;
        if (isOpen("localhost", TUNNEL_PORT, 500))
            return "http://localhost:" + TUNNEL_PORT;
        if (isOpen("localhost", LOCAL_OLLAMA_PORT, 500))
            return "http://localhost:" + LOCAL_OLLAMA_PORT;

        throw new IOException("Ollama 서버에 연결할 수 없습니다. "
                + "학교 밖이면 바탕화면 gpu-lab-tunnel.bat 터널 창을 켜 두세요. "
                + "(확인한 주소: " + SCHOOL_HOST + ":" + SCHOOL_PORT
                + ", localhost:" + PORT_FORWARD_PORT
                + ", localhost:" + TUNNEL_PORT
                + ", localhost:" + LOCAL_OLLAMA_PORT + ")");
    }

    private static boolean isOpen(String host, int port, int timeoutMs) {
        try (Socket socket = new Socket()) {
            socket.connect(new InetSocketAddress(host, port), timeoutMs);
            return true;
        } catch (IOException e) {
            return false;
        }
    }

    // 시스템 속성(-DOLLAMA_URL=...) → 환경변수 순서로 읽는다. 없으면 기본값
    static String setting(String name, String defaultValue) {
        String value = System.getProperty(name, System.getenv(name));
        if (value == null || value.trim().isEmpty()) return defaultValue;
        return value.trim().replaceAll("/+$", "");
    }

    public String ask(String question)
            throws IOException, InterruptedException {

        JsonObject body = new JsonObject();
        body.addProperty("model", MODEL);
        body.addProperty("prompt", question);
        body.addProperty("stream", false);

        URI uri = URI.create(baseUrl() + "/api/generate");
        HttpRequest request = HttpRequest.newBuilder()
                .uri(uri)
                .timeout(Duration.ofSeconds(180))
                .header("Content-Type", "application/json")
                .POST(HttpRequest.BodyPublishers.ofString(
                        body.toString(),
                        StandardCharsets.UTF_8))
                .build();

        HttpResponse<String> response;
        try {
            response = client.send(request,
                    HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8));
        } catch (java.net.ConnectException e) {
            throw new IOException("Ollama 서버(" + uri + ")에 연결할 수 없습니다.", e);
        } catch (java.net.http.HttpTimeoutException e) {
            throw new IOException("Ollama 응답 시간이 초과되었습니다. 잠시 후 다시 시도하세요.", e);
        }

        if (response.statusCode() != 200) {
            throw new IOException(
                    "Ollama 오류: HTTP " + response.statusCode()
                    + "\n" + response.body());
        }

        JsonObject result = JsonParser
                .parseString(response.body())
                .getAsJsonObject();

        if (!result.has("response")
                || result.get("response").isJsonNull()) {
            throw new IOException("Ollama 응답에 답변이 없습니다.");
        }

        return result.get("response").getAsString();
    }
}
