/**
 * 订单状态枚举
 */
export enum OrderStatus {
  /** 待付款 */
  PENDING_PAYMENT = 'pending_payment',
  /** 已付款/待发货 */
  PAID = 'paid',
  /** 运输中 */
  SHIPPED = 'shipped',
  /** 已完成 */
  COMPLETED = 'completed',
  /** 已取消 */
  CANCELLED = 'cancelled',
  /** 退款中 */
  REFUNDING = 'refunding',
  /** 已退款 */
  REFUNDED = 'refunded'
}

// 示例用法
console.log('订单状态枚举定义完成');
console.log(OrderStatus.PENDING_PAYMENT); // 输出: pending_payment