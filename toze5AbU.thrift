namespace js payment_service
namespace py payment_service
namespace java com.example.payment

enum PaymentStatus {
  PENDING = 0,
  COMPLETED = 1,
  FAILED = 2,
  REFUNDED = 3,
}

enum PaymentMethod {
  CREDIT_CARD = 0,
  DEBIT_CARD = 1,
  BANK_TRANSFER = 2,
  PIX = 3,
  PAYPAL = 4,
}

struct PaymentRequest {
  1: string transaction_id,
  2: double amount,
  3: string currency,
  4: PaymentMethod method,
  5: string customer_id,
  6: optional string description,
}

struct PaymentResponse {
  1: string transaction_id,
  2: PaymentStatus status,
  3: string confirmation_code,
  4: i64 timestamp,
  5: optional string error_message,
}

struct RefundRequest {
  1: string transaction_id,
  2: double amount,
  3: optional string reason,
}

struct RefundResponse {
  1: string refund_id,
  2: string original_transaction_id,
  3: PaymentStatus status,
  4: i64 timestamp,
}

struct TransactionQuery {
  1: optional string customer_id,
  2: optional PaymentStatus status,
  3: optional i64 start_date,
  4: optional i64 end_date,
  5: i32 offset,
  6: i32 limit,
}

struct TransactionList {
  1: list<PaymentResponse> transactions,
  2: i32 total_count,
}

exception PaymentException {
  1: string message,
  2: i32 error_code,
}

service PaymentService {
  PaymentResponse processPayment(1: PaymentRequest request) throws (1: PaymentException ex),
  
  PaymentResponse getTransaction(1: string transaction_id) throws (1: PaymentException ex),
  
  TransactionList listTransactions(1: TransactionQuery query) throws (1: PaymentException ex),
  
  RefundResponse processRefund(1: RefundRequest request) throws (1: PaymentException ex),
  
  bool cancelTransaction(1: string transaction_id) throws (1: PaymentException ex),
  
  string getPaymentStatus(1: string transaction_id) throws (1: PaymentException ex),
}
