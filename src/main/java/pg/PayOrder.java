package pg;

import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import my.model.Cart;
import my.model.Purchase;

// 결제를 기다리는 주문 (아직 DB에 저장하지 않은 주문)
// order.jsp가 주문서 내용으로 만들어 세션 PAY_ORDER에 넣고 → PaymentServlet이 결제 화면에 보여 주고
// → 결제가 끝나면 order/orderSave.jsp가 꺼내서 DB에 저장한다.
public class PayOrder {

	private final String orderId = UUID.randomUUID().toString();   // 토스페이먼츠에 보내는 주문번호 (결제마다 새로 만듦)
	private final Purchase purchase;   // 받는 사람, 전화번호, 주소, 요청사항, 배송비, 결제 금액
	private final List<Cart> items;    // 주문할 상품 번호와 수량 (장바구니를 복사해 둔 것)
	private final String orderName;    // 결제창에 보이는 이름 (예: 돔 텐트 4~5인 외 2건)

	public PayOrder(Purchase purchase, List<Cart> cart) {
		this.purchase = purchase;
		this.items = new ArrayList<Cart>();
		for (Cart c : cart) {
			Cart copy = new Cart(c.getProductId(), c.getAmount());   // 결제 중에 장바구니를 바꿔도 영향 없게 복사
			this.items.add(copy);
		}
		String first = cart.get(0).getName() == null ? "모닥 상품" : cart.get(0).getName();
		if (first.length() > 80) first = first.substring(0, 80);
		this.orderName = cart.size() > 1 ? first + " 외 " + (cart.size() - 1) + "건" : first;
	}

	public String getOrderId() {
		return orderId;
	}

	public Purchase getPurchase() {
		return purchase;
	}

	public List<Cart> getItems() {
		return items;
	}

	public String getOrderName() {
		return orderName;
	}

	public int getAmount() {
		return purchase.getTotal();
	}
}
