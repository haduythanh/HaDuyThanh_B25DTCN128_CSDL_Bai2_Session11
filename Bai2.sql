-- Phần A : Phân tích
-- mã vật tư item_id = 10 gõ nhầm -50 thay vì 50
CALL AddInventory(10, -50);
-- Lệnh UPDATE hiện tại thực hiện phép tính: stock_quantity = stock_quantity + (-p_quantity). 
-- Về mặt toán học, cộng một số âm tương đương với phép trừ, khiến số lượng tồn kho bị giảm xuống ngoài ý muốn thay vì được nhập thêm.

-- Phần B: Sửa chữa mã nguồn
-- Viết lệnh DROP để xóa thủ tục cũ.
DROP PROCEDURE IF EXISTS AddInventory;

-- Viết lệnh CREATE tạo lại thủ tục AddInventory mới. Cấu trúc mã phải đảm bảo: Chỉ thực hiện cộng kho nếu dữ liệu truyền vào hợp lệ theo đúng quy tắc hệ thống.
DELIMITER //
CREATE PROCEDURE AddInventory(
    IN p_item_id INT, 
    IN p_quantity INT,
    OUT p_thong_bao VARCHAR(100)
)
BEGIN
    IF p_quantity > 0 THEN
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
        SET p_thong_bao = 'Đã nhập thêm hàng';
    ELSE
        SET p_thong_bao = 'Nhập lại số lượng';
    END IF;
END 
// DELIMITER ;

SET @ket_qua = '';
CALL AddInventory(10, -50, @ket_qua);
SELECT @ket_qua; 
-- Thử nhập kết quả là âm lỗi gõ nhầm