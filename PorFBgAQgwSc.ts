/**
 * 订单状态枚举
 */
export enum OrderStatus {
  /** 待付款 */
  PENDING_PAYMENT = 'PENDING_PAYMENT',
  /** 已付款 */
  PAID = 'PAID',
  /** 已发货 */
  SHIPPED = 'SHIPPED',
  /** 已完成 */
  COMPLETED = 'COMPLETED',
  /** 已取消 */
  CANCELLED = 'CANCELLED',
  /** 退款中 */
  REFUNDING = 'REFUNDING',
  /** 已退款 */
  REFUNDED = 'REFUNDED'
}

// 示例用法
const currentOrderStatus: OrderStatus = OrderStatus.PAID;
console.log('当前订单状态:', currentOrderStatus);

// 导出类型以供其他文件使用
export type { OrderStatus as OrderStatusType };