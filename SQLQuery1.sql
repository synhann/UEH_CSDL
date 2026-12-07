--1. Liệt kê toàn bộ thông tin của các sinh viên trong bảng SINHVIEN.
select * from sinhvien;
--2. Liệt kê mã sinh viên, họ tên và ngày sinh của tất cả sinh viên.
select masv, tensv, ngaysinh from sinhvien;
--3. Liệt kê danh sách các mã lớp không trùng nhau mà sinh viên đang theo học.
select distinct malop from sinhvien;
--4. Liệt kê danh sách các môn học, chỉ hiển thị tên môn học và số tín chỉ.
select tenmh, sotc from monhoc;
--5. Hiển thị 3 sinh viên đầu tiên trong bảng SINHVIEN bằng TOP.
select top 3 * from sinhvien;
--6. Liệt kê 5 sinh viên có ngày sinh gần đây nhất.
select top 5 * from sinhvien order by ngaysinh desc;
--7. Tìm danh sách sinh viên thuộc lớp L01.
select * from sinhvien 
where malop = 'L01';
--8. Tìm các sinh viên có giới tính Nam.
select * from sinhvien 
where gioitinh = 'nam';
--9. Tìm các sinh viên nữ thuộc lớp L01.
select * from sinhvien 
where gioitinh = N'nữ' and malop = 'L01';
--10. Tìm các sinh viên nam hoặc sinh viên thuộc lớp L02.
select * from sinhvien 
where gioitinh = 'nam' or malop = 'L02';
--11. Tìm các sinh viên không thuộc lớp L01.
select * from sinhvien 
where not malop = 'L01';
--12. Tìm sinh viên có ngày sinh trước ngày 01/01/2003.
select * from sinhvien 
where ngaysinh < '01/01/2003';
--13. Tìm sinh viên nữ sinh trong năm 2003.
select * from sinhvien 
where gioitinh = N'nữ' and year(ngaysinh) = '2003';
--14. Tìm sinh viên thuộc lớp L01 hoặc L03, đồng thời có giới tính Nam.
select * from sinhvien 
where (malop = 'L01' or malop = 'L03') and gioitinh = 'nam';
--15. Liệt kê sinh viên theo thứ tự ngày sinh tăng dần.
select * from sinhvien order by ngaysinh asc;
--16. Liệt kê sinh viên theo thứ tự ngày sinh giảm dần.
select * from sinhvien order by ngaysinh desc;
--17. Tìm các sinh viên có năm sinh từ 2001 đến 2003.
select * from sinhvien where year(ngaysinh) between 2001 and 2003;
--18. Tìm các sinh viên thuộc lớp L01, L02 hoặc L04 bằng IN.
select * from sinhvien where malop in ('L01', 'L02', 'L04');
--19. Tìm các môn học có số tín chỉ từ 3 đến 4.
select * from monhoc where sotc between 3 and 4;
--20. Liệt kê sinh viên theo thứ tự lớp tăng dần, trong mỗi lớp sắp xếp họ tên theo thứ tự ABC.
select * from sinhvien order by malop asc, tensv asc;
--21. Tìm sinh viên có họ tên bắt đầu bằng Nguyễn.
select * from sinhvien where tensv like N'Nguyễn%';
--22. Tìm sinh viên có họ tên kết thúc bằng Lan.
select * from sinhvien where tensv like N'%Lan';
--23. Tìm sinh viên có họ tên chứa từ Văn.
select * from sinhvien where tensv like N'%Văn%';
--24. Tìm sinh viên có tên bắt đầu bằng ký tự T hoặc L.
select * from sinhvien where tensv like N'[TL]%';
--25. Tìm sinh viên có họ tên không chứa từ Nguyễn.
select * from sinhvien where tensv not like N'%Nguyễn%';
--26. Đếm tổng số sinh viên hiện có trong CSDL.
select count(*) as tong_so_sinh_vien from sinhvien;
--27. Tính tổng số tín chỉ của tất cả các môn học.
select sum(sotc) as tong_so_tin_chi from monhoc;
--28. Tìm điểm cao nhất và điểm thấp nhất trong bảng DIEM.
select max(diem) as diem_cao_nhat, min(diem) as diem_thap_nhat from diem;
--29. Tính điểm trung bình của toàn bộ các lượt đánh giá môn học.
select avg(diem) as diem_trung_binh from diem;
--30. Đếm số lượng sinh viên nam và số lượng sinh viên nữ.
select gioitinh, count(*) as so_luong from sinhvien group by gioitinh;
--31. Thống kê số lượng sinh viên theo từng lớp.
select malop, count(*) as so_luong_sinh_vien from sinhvien group by malop;
--32. Thống kê số lượng sinh viên theo giới tính.
select gioitinh, count(*) as soluong from sinhvien group by gioitinh
--33. Tính điểm trung bình của từng sinh viên.
select masv, avg(diem) as diem_trung_binh from diem group by masv;
--34. Tính điểm trung bình của từng môn học.
select mamh, avg(diem) as diem_trung_binh from diem group by mamh;
--35. Liệt kê các môn học có từ 5 sinh viên trở lên có điểm.
select mamh, count(*) as so_luong from diem group by mamh having count(*) >= 5;
--36. Liệt kê những lớp có số lượng sinh viên lớn hơn 2.
select malop, count(*) as so_luong from sinhvien group by malop having count(*) > 2;
--37. Tìm các sinh viên có điểm trung bình lớn hơn 7.5.
select masv, avg(diem) as diem_trung_binh from diem group by masv having avg(diem) > 7.5;
--38. Tìm các môn học có điểm trung bình lớn hơn 7.
select mamh, avg(diem) as diem_trung_binh from diem group by mamh having avg(diem) > 7;
--39. Thống kê số lượng sinh viên đạt điểm từ 8 trở lên theo từng môn học.
select mamh, count(*) as so_luong from diem where diem >= 8 group by mamh;
--40. Tìm những lớp có số lượng sinh viên nam lớn hơn 1.
select malop, count(*) as so_luong_svnam from sinhvien 
where gioitinh = 'nam'
group by malop having count(*) > 1;
--41. Liệt kê mã sinh viên, họ tên và tên lớp của từng sinh viên.
--42. Liệt kê mã sinh viên, họ tên, tên môn học và điểm số của sinh viên.
--43. Liệt kê thông tin sinh viên gồm mã sinh viên, họ tên, tên lớp, tên môn học và
--điểm số.
--44. Tìm danh sách sinh viên có điểm môn Cơ sở dữ liệu lớn hơn hoặc bằng 8.
--45. Liệt kê sinh viên học môn Lập trình SQL và có điểm từ 7 trở lên.
--46. Liệt kê họ tên sinh viên, tên môn học và điểm, sắp xếp theo điểm giảm dần.
--47. Tìm điểm trung bình của từng sinh viên, kèm theo họ tên và tên lớp.
--48. Tính điểm trung bình của từng lớp.

--49. Tìm danh sách sinh viên thuộc lớp có tên là Công nghệ thông tin bằng truy vấn
--con.
--50. Tìm danh sách sinh viên không thuộc lớp Công nghệ thông tin bằng NOT IN.
--51. Tìm sinh viên đã có ít nhất một môn học được ghi nhận điểm.
--52. Tìm sinh viên chưa có điểm ở bất kỳ môn học nào.
--53. Tìm sinh viên có điểm môn Cơ sở dữ liệu lớn hơn 8.
--54. Tìm sinh viên có điểm cao nhất trong bảng DIEM.

--55. Tìm các sinh viên có điểm cao hơn ít nhất một điểm số trong môn Toán cao
--cấp.
--
--56. Tìm các sinh viên có điểm cao hơn tất cả điểm số của môn Kinh tế vi mô.
--57. Tìm các sinh viên có điểm bằng điểm cao nhất trong bảng DIEM bằng ALL.
--58. Tìm những sinh viên có điểm môn Cơ sở dữ liệu cao hơn ít nhất một sinh viên
--thuộc lớp L02.
--59. Tìm những sinh viên có điểm môn Cơ sở dữ liệu cao hơn tất cả sinh viên
--thuộc lớp L02.
--Dạng 10. EXISTS
--60. Tìm các lớp học có ít nhất một sinh viên.
--61. Tìm các lớp học chưa có sinh viên nào.
--62. Tìm các sinh viên có ít nhất một môn học đạt điểm từ 9 trở lên.
--63. Tìm các sinh viên đã học môn Cơ sở dữ liệu.
--64. Tìm các môn học có ít nhất một sinh viên đạt điểm dưới 5.

--65. Liệt kê mã sinh viên đã có điểm bằng INTERSECT.
--66. Liệt kê mã sinh viên chưa có điểm bằng EXCEPT.
--67. Tìm sinh viên đã học cả môn Cơ sở dữ liệu và môn Lập trình SQL bằng
--INTERSECT.
--68. Tìm sinh viên đã học môn Cơ sở dữ liệu nhưng chưa học môn Khoa học dữ
--liệu bằng EXCEPT.
--69. Tìm những sinh viên vừa học môn Toán cao cấp vừa học môn Khoa học dữliệu.

--Các tập dưới đây yêu cầu kết hợp nhiều kỹ thuật truy vấn. Sinh viên cần tự lựa
--chọn cách viết câu lệnh phù hợp.
--70. Liệt kê danh sách sinh viên có điểm trung bình từ 8 trở lên, bao gồm mã sinh
--viên, họ tên, tên lớp và điểm trung bình.
--71. Tìm sinh viên có điểm trung bình cao nhất trong toàn trường.
--72. Tìm môn học có điểm trung bình cao nhất.
--
--73. Tìm những sinh viên có điểm tất cả các môn đã học đều từ 5 trở lên.
--74. Tìm những sinh viên có ít nhất một môn học bị điểm dưới 5.
--75. Tìm sinh viên học nhiều môn nhất.
--76. Thống kê số sinh viên tham gia học từng môn, sắp xếp theo số lượng giảm
--dần.
--77. Tìm lớp có điểm trung bình cao nhất.
--78. Liệt kê những sinh viên chưa học môn Khoa học dữ liệu.
--79. Tìm những sinh viên có điểm trung bình cao hơn điểm trung bình chung của
--toàn bộ sinh viên.
--80. Liệt kê danh sách sinh viên có điểm cao nhất ở từng môn học, bao gồm mã sinh viên, họ tên, tên môn học và điểm.