# Bằng chứng kiểm thử — cập nhật 27/11/2026

## Dùng thử: mở lại đúng kho đã tạo — 27/11/2026

- `MO-BAN-DUNG-THU-04.cmd` kiểm tra tệp kho thử trước khi khởi động; nếu không tìm thấy, tệp báo lỗi và không tạo kho rỗng. Khi có tệp, launcher chuyển đúng `--data-dir`, cổng 8879 và `--no-refresh` cho ứng dụng.
- Kiểm tra trên `USERPROFILE` tạm: trường hợp thiếu tệp thoát mã 1 và không tạo thư mục; trường hợp có tệp giả dùng `python.cmd` giả xác nhận các tham số và thoát mã 0. Bộ `tests.test_startup` đạt 5/5 trước và sau thay đổi. Không mở kho thử có dữ liệu của người dùng, không kiểm tra giao diện hay khởi động thật qua launcher trong lượt này.
- Kiểm tra bổ sung cùng ngày: dùng `USERPROFILE` và SQLite tạm có một tin giả, chạy launcher với wrapper gọi Python thật và bổ sung `--no-browser`. Server thực khởi động trên cổng 8879; `/api/state` trả đúng đường dẫn kho tạm và một tin. Đã dừng đúng tiến trình thử và dọn kho tạm. Không kiểm tra thao tác tự mở trình duyệt hoặc chạy trên kho của người dùng.


## APR-03 / QA-02: dán đoạn Facebook giả từ Edge — 09/11/2026

- Trên kho SQLite tạm, chọn phiên bản Facebook đã duyệt và bấm **Sao chép đoạn 1** trong Edge; giao diện báo đã sao chép. Người dùng tự dán vào trang soạn thảo và xác nhận có nội dung tiếng Việt, emoji 😀, dòng mới và URL `https://example.com/clipboard-source` như mẫu. Không có bài đăng thật; server và kho giả đã dừng và dọn.
- Đây là xác nhận một đoạn Facebook qua Edge và thao tác dán của người dùng, không phải đối chiếu byte, không bao phủ mọi trình duyệt, kênh hay fallback. Kết hợp test HTTP ba kênh và handler sao chép/tải/fallback, APR-03 đạt trong phạm vi chức năng đã thử; QA-02 và G4 vẫn mở cho phạm vi còn lại.

## DB-02 / khởi động: cổng bận không mở kho — 09/11/2026

- Trước sửa, tiến trình mở `Newsroom` trước khi giữ cổng: test với cổng đã có listener và thư mục đích chưa tồn tại thất bại vì kho vẫn được tạo. Nay chế độ server giữ cổng trước khi mở hoặc nâng cấp kho; nếu khởi tạo kho lỗi thì đóng cổng. Lệnh một lần `--backup` và `--collect` không cần giữ cổng server.
- Năm test trong `tests/test_startup.py` đạt: cổng bận không tạo kho mới; fixture schema 3 giữ byte/version và không tạo backup khi cổng bận; lỗi khởi tạo giải phóng cổng; server mới phục vụ `/api/state` từ kho tạm; backup vẫn chạy khi cổng bận. Schema 3 chỉ là fixture; không dùng SQLite vận hành. Có một lượt test đầu lỗi dọn thư mục vì kết nối test chưa đóng; đã sửa test và dọn thư mục tạm đó.
- Hồi quy đầy đủ sau sửa đạt 263/263 Python và 90/90 JavaScript trên cùng mã ứng dụng. Chưa thử mọi lỗi hệ thống hoặc các tiến trình khác dùng cùng kho trên các cổng khác nhau.

## QA-01: hồi quy đầy đủ trên commit cb33088 — 09/11/2026

- `python -B -m unittest discover -s tests -q`: 258/258; `node --test` với sáu tệp được liệt kê trong README: 90/90. Hai bộ chạy trên cùng commit `cb33088`; dữ liệu kiểm thử và khôi phục đều ở thư mục tạm.
- Kết quả tự động không thay thế QA trình duyệt, clipboard hệ điều hành, đối chiếu policy nền tảng hoặc quyết định vận hành. Cần chạy lại sau thay đổi mã và trước phát hành.

## BASE-03 / TEXT-03: tập emoji Unicode 15.1 phía X — 09/11/2026

- `test_x_counts_each_fully_qualified_unicode_151_emoji` đọc đủ 3.773 chuỗi `fully-qualified` trong tệp emoji 15.1 đã ghim và kiểm tra bộ đếm X cho mỗi chuỗi đứng riêng, đứng giữa hai chữ ASCII và lặp hai lần. Bộ `tests.test_social_conformance` đạt 12/12 test, gồm kiểm tra hash tệp nguồn.
- Đây là đối chiếu chính sách và dữ liệu đã chọn trong ứng dụng, không phải so sánh 3.773 chuỗi với composer X; không bao phủ emoji mới hơn, mọi dạng ghép, URL hay khác biệt của nền tảng. BASE-03 vẫn mở. Lần truy cập tài liệu `developers.facebook.com/docs/threads/posts` trả HTTP 429 nên không dùng nội dung của trang đó làm bằng chứng về cách đếm Threads.

## BASE-02 / APR-02: nhận bản tin thay đổi qua HTTP — 09/11/2026

- Với kho giả có mục đã kiểm chứng, test `test_variant_adoption_requires_separate_checklist_over_http` kiểm tra lưu khi thiếu xác nhận nhận bản tin trả 409 và không đổi phiên bản; gửi xác nhận cùng checklist thì lưu được nhưng checklist vẫn bị xóa. Duyệt trước khi xác nhận lại bị từ chối vì thiếu năm mục kiểm tra; sau lần lưu checklist riêng, duyệt và xuất thành công.
- Đây là một chuỗi HTTP cụ thể; chưa chứng minh mọi tổ hợp request, lỗi mạng hoặc hành vi giao diện. BASE-02 vẫn mở để đối chiếu hợp đồng đầy đủ.

## APR-04 / QA-02: kiểm tra revision khi tải vùng ghi nhận — 09/11/2026

- Khi ghi nhận xảy ra giữa các lần tải, ID bản duyệt có thể không đổi dù revision phiên bản đã đổi. UI đọc lại phiên bản, đối chiếu ID, revision và ID bản duyệt; trong lúc kiểm tra, vùng sửa phiên bản đã duyệt tạm thời không tương tác được. Nếu dữ liệu không khớp, vùng sửa cũ được thay bằng cảnh báo mở lại.
- Hai test JavaScript kiểm tra lịch trình ghi nhận xen giữa các phản hồi và trạng thái không tương tác trong lúc chờ. Test tái hiện lỗi trước sửa; hồi quy sau sửa đạt 256/256 Python và 90/90 JavaScript; `node --check` và `git diff --check` đạt.
- Trên Edge với SQLite và URL giả, trì hoãn phản hồi và ghi nhận xen giữa các lần đọc: vùng sửa không xuất hiện trong cây trợ năng khi chờ, Tab đi từ chọn phiên bản sang chọn kênh rồi nút tạo; sau đó cảnh báo mở lại xuất hiện. Mở lại bản tin hiển thị tiến độ 1/2, URL giả và phiên bản bị khóa. Không kết nối hay đăng lên X, không dùng kho vận hành.
- Đây là kiểm tra các lịch trình cụ thể, không ngăn thay đổi sau lần kiểm tra cuối hoặc bao phủ mọi lỗi mạng, trình duyệt và cuộc đua. APR-04 và QA-02 vẫn mở.

## APR-04 / QA-02: không ghép bản duyệt với ghi nhận khác — 07/11/2026

- Trước sửa, test handler tái hiện vùng xuất chấp nhận snapshot cũ và ghi nhận hiệu lực thuộc approval ID mới. Các phản hồi phiên bản, export và publications được tải riêng, nên thao tác sửa/duyệt lại/ghi nhận tại cửa sổ khác có thể xen giữa các lần đọc.
- UI nay đối chiếu approval ID của phiên bản và snapshot với mọi ghi nhận hiệu lực, đồng thời kiểm tra vị trí đoạn; thiếu ID, khác ID hoặc vị trí ngoài bản duyệt làm vùng xuất không hiển thị và báo mở lại. Test handler kiểm tra cả hai kiểu lệch ID, thiếu ID, sai vị trí và trường hợp khớp. Các fixture handler cũ được bổ sung approval ID theo cấu trúc API thực tế, không bỏ điều kiện kiểm tra cũ.
- Trên Edge với kho SQLite giả, server thử tiêm sửa phiên bản X, duyệt lại và ghi URL giả giữa phản hồi export cũ và danh sách ghi nhận mới. UI hiện cảnh báo và không ghép URL mới vào vùng xuất cũ; mở lại bản tin thấy bản duyệt mới cùng URL giả đúng. Đây là một lịch trình được tiêm, không phải nhiều cửa sổ hay lỗi mạng thật; không kết nối X. Kiểm tra không khóa các cửa sổ khác và không bảo đảm phát hiện thay đổi sau phản hồi. APR-04 và QA-02 vẫn mở.
- Hồi quy sau sửa đạt 256/256 Python, 88/88 JavaScript và `node --check` đạt.

## BASE-03 / PUB-02: so trùng chữ hoa/thường của mã URI Threads — 07/11/2026

- Hồi quy nền ba test URL Threads/Facebook liên quan đạt. Test service mới tái hiện ba cặp URL dạng đầy đủ hiện được validator chấp nhận nhưng chỉ khác chữ hoa/thường trong `%XX` như `a%2fb`/`a%2Fb`: trước sửa cả ba cặp đều được ghi thành hai lượt. Đây là URL giả; chưa xác minh Meta chấp nhận dạng này.
- Theo [RFC 3986 mục 2.1](https://www.rfc-editor.org/rfc/rfc3986#section-2.1), chữ số hex trong một octet mã hóa không phân biệt hoa/thường. Khóa so trùng nay chuẩn hóa chữ số hex của các byte vẫn mã hóa; không giải mã byte dành riêng hoặc giải mã hai lần, không đổi chữ thường/hoa ngoài escape và không viết lại URL đã lưu. Test service xác nhận chặn ghi trùng và đính chính cùng khóa, giữ nguyên trạng thái/lịch sử sau mở lại; test HTTP xác nhận 409 với đích đối soát và không thêm ghi nhận.
- Hồi quy sau sửa đạt 256/256 Python và 87/87 JavaScript. Quy tắc là so sánh URI trong phạm vi bộ nhận diện hiện có, không chứng minh URL thật tồn tại, mọi alias, hay phát hiện tự động các bản ghi trùng đã có. BASE-03 và QA tổng thể vẫn mở; không kết nối nền tảng hoặc thay dữ liệu vận hành.

## APR-04 / APPROVE-05: sửa và duyệt cạnh tranh qua HTTP — 07/11/2026

- Hồi quy nền của hai test service về sửa/duyệt và sửa bản tin/ghi nhận đạt 2/2. Test HTTP mới dùng hai request cùng revision trên server và SQLite giả; giữ transaction đầu sau khi lấy phiên bản, chờ request thứ hai đến `BEGIN IMMEDIATE`, rồi thả transaction. Thực hiện riêng cả hai thứ tự: lưu trước và duyệt trước.
- Mỗi thứ tự có một phản hồi 200 và một 409. Khi lưu thắng, nội dung mới được giữ, không có bản duyệt và export bị từ chối. Khi duyệt thắng, snapshot giữ nội dung cũ, hash khớp snapshot, lịch sử khớp và export trả đúng văn bản của snapshot. Mỗi lượt chỉ tăng một revision và thêm một mục lịch sử.
- Test mới chạy lại ba lần đều đạt; hồi quy sau bổ sung đạt 255/255 Python. Bộ JavaScript gần nhất đạt 87/87 trên cùng mã ứng dụng. Test này điều phối đúng hai lịch trình với một phiên bản X, không mô phỏng mất kết nối, mọi thao tác hay tương tác trình duyệt. Không thay đổi mã ứng dụng; APR-04 và QA-02 tổng thể vẫn mở.

## APR-03 / QA-02: bàn phím vùng xuất trên Edge — 07/11/2026

- Trên Edge với server mã `c56f510` và kho SQLite giả riêng, chọn bản X đã duyệt có hai đoạn. Từ ô nội dung bản duyệt đoạn 1, nhấn Tab lần lượt tới nút sao chép đoạn 1, ô URL đoạn 1, nút ghi nhận đoạn 1, ô nội dung bản duyệt đoạn 2 và nút sao chép đoạn 2. Enter trên nút sao chép đoạn 2 hiển thị thông báo đã sao chép; Tab tiếp tới ô URL đoạn 2. Không ghi nhận hay đăng bài.
- Với bản Facebook giả trên cùng kho, nút sao chép báo thành công nhưng Ctrl+V qua công cụ trình duyệt vào ô lời mở nhận nội dung cũ khác bản duyệt. Đã xóa phần dán thử mà không lưu. Công cụ mở Notepad++ báo `GetCursorPos failed: Access is denied`, nên chưa kiểm tra được clipboard Windows bằng ứng dụng khác trong lượt này. Kết quả không đủ kết luận nguyên nhân thuộc ứng dụng hay công cụ; không coi lượt sao chép là đã đối chiếu clipboard thật.
- Đây là một chuỗi bàn phím cho một bản X và một lượt sao chép Facebook; chưa kiểm tra trình đọc màn hình, mọi kênh, clipboard hệ điều hành hoặc các luồng chưa lưu khác. Server thử đã dừng; APR-03 và QA-02 vẫn mở.

## BASE-02 / NEWS-06: mã hóa JSON của POST — 07/11/2026

- Hồi quy trước sửa trên mã `4841d88`: 253/253 Python và 87/87 JavaScript. Test HTTP mới tái hiện JSON UTF-16, UTF-16LE, UTF-32 và UTF-32LE được parser tự nhận và tạo bản tin trên kho giả dù hợp đồng dùng UTF-8.
- Sau sửa, server giải mã UTF-8 trước khi phân tích JSON. Test HTTP kiểm tra UTF-16/32 có BOM và dạng LE/BE không BOM, cùng byte UTF-8 không hợp lệ: trả 400 và không tạo bản tin. UTF-8 có và không có BOM vẫn tạo bản tin tiếng Việt; các test HTTP về emoji, surrogate đơn và request bị cắt cũng đạt. Client cũ gửi UTF-16/32 cần đổi sang UTF-8; không thay đổi kích thước body tối đa hoặc hành vi xử lý JSON khác theo chủ ý.
- Hồi quy sau sửa đạt 254/254 Python và 87/87 JavaScript. Đây là kiểm tra với kho tạm và các trường hợp mã hóa được nêu, không xác nhận mọi payload hoặc toàn bộ hợp đồng API. BASE-02 tiếp tục mở.

## BASE-03 / TEXT-03: đối chiếu lại bộ đếm trên Edge — 07/11/2026

- Trong composer Threads đã đăng nhập, `a` lặp 499 lần cộng `😀` hiện còn 0; `a` lặp 498 lần cộng `e` và dấu sắc tổ hợp U+0301 cũng còn 0; `a` lặp 499 lần cộng `👨‍👩‍👧‍👦` hiện −6 và nút thêm vào thread bị vô hiệu. Bộ đếm cục bộ lần lượt trả 500, 500 và 506.
- Trong composer X đã đăng nhập, `a` lặp 278 lần cộng `😀`, rồi cùng 278 chữ `a` cộng `👨‍👩‍👧‍👦`, đều hiện còn 0. Mẫu `a` lặp 256 lần, một dấu cách và `https://example.com/long-example` cũng hiện còn 0. Bộ đếm cục bộ trả 280 cho cả ba mẫu; riêng URL mẫu tương ứng 23 đơn vị.
- Đây là quan sát trên giao diện và tài khoản đã thử, không chứng minh mọi chuỗi Unicode, URL, loại tài khoản hoặc hành vi đăng. Đã xóa các chuỗi thử khỏi hai ô soạn và không đăng bài. BASE-03 và FMT-02 vẫn mở; Threads tiếp tục được ghi là ước lượng.

## DB-02 / QA-03: tránh ghi đè tệp sao lưu trùng tên — 07/11/2026

- Trên kho giả, test tái hiện trước sửa hai lần sao lưu cùng tên có thể ghi đè tệp trước, và sao lưu lỗi để lại tệp chưa hoàn tất. Test riêng tái hiện cùng vấn đề tên trùng ở sao lưu trước migration schema 3 → 4. Sau sửa, hai đường dùng chế độ tạo tệp độc quyền và thử tên khác nếu trùng; lỗi trong quá trình sao lưu cố gắng dọn tệp vừa tạo, giữ tệp có sẵn. Nếu cả mười tên đều trùng thì dừng, không ghi đè.
- Test kiểm tra tệp sao lưu có sẵn giữ nguyên byte, tệp mới có dữ liệu tương ứng, dữ liệu/phiên bản legacy giả và bản xuất được giữ, lỗi sao lưu không để lại tệp giả chưa hoàn tất. Đây là kiểm thử fixture với lỗi được tiêm; không thử trên SQLite vận hành, không chứng minh hành vi khi mất điện, kết thúc cưỡng bức hoặc tiến trình khác can thiệp tệp. Không tự xóa các bản sao đã tồn tại.
- Hồi quy sau sửa đạt 253/253 Python và 87/87 JavaScript. Test mô phỏng ghi đồng thời trong lúc sao lưu trước migration vẫn đạt sau khi cập nhật đường dẫn mock sang helper dùng chung.

## PUB-02 / POST-03: ghi nhận đồng thời và khóa chống lặp — 07/11/2026

- Test `test_concurrent_recording_keys_are_idempotent_and_global_across_channels` dùng hai luồng trên kho SQLite giả cho từng kênh. Hai yêu cầu cùng khóa/cùng nội dung trả cùng ID, chỉ có một publication và sự kiện, revision tăng một lần và phiên bản được khóa. Hai yêu cầu khác kênh dùng cùng khóa nhưng payload khác có một lượt thành công và một conflict; phiên bản thua và danh sách ghi nhận của nó không đổi.
- Cùng với các test retry khi phản hồi bị ngắt, khóa snapshot, URL trùng cùng đoạn/biến thể/legacy và các lượt UI đã ghi bên dưới, PUB-02 được đánh dấu hoàn tất **phạm vi chức năng của bộ nhận diện hiện tại**. Việc này không chứng minh mọi URL alias Facebook/Threads được phát hiện, mọi thứ tự mạng, hoặc kết quả khi mạng thật gián đoạn; BASE-03, G5 và QA-02 vẫn mở. Không sửa mã ứng dụng hay gửi yêu cầu đăng bài.
- Toàn bộ 249 test Python đạt sau bổ sung; JavaScript gần nhất đạt 87/87 trên cùng mã ứng dụng.

## APR-03 / QA-02: nhãn đầu ra đã duyệt và lịch sử — 07/11/2026

- Khu vực xuất nay giải thích các đoạn hiển thị là bản duyệt đã lưu, không phản ánh phần chưa lưu; ô văn bản có tên phân biệt đoạn đã duyệt hoặc đoạn lịch sử và số thứ tự. Hướng dẫn sử dụng cũng làm rõ giới hạn của thao tác chọn văn bản, `Ctrl+C` trực tiếp và cảnh báo URL Facebook mã hóa.
- Test DOM giả mới thất bại trước sửa do các ô thiếu tên, sau sửa xác nhận nhãn hai đoạn cho cả trạng thái xuất và lịch sử; hai test hiện có về hướng dẫn lịch sử và tải tệp vẫn đạt. Trên trình duyệt tích hợp với bản X hai đoạn đã duyệt và dữ liệu giả, cây accessibility hiện tên riêng cho hai ô và lời nhắc bản đã lưu; Tab từ ô đoạn 1 đến nút sao chép đoạn 1. Chưa thử nhãn lịch sử qua UI, trình đọc màn hình hay mọi kích thước giao diện.
- Hồi quy sau sửa: 248/248 Python, 87/87 JavaScript và `node --check` đạt. QA-02 và APR-03 vẫn mở; việc đặt tên accessibility không chứng minh trải nghiệm trình đọc màn hình hoàn chỉnh.

## SOURCE-01 / TEXT-01: hai mục cùng URL nguồn — 07/11/2026

- Test `test_shared_source_url_retains_per_item_attribution_across_channels` tạo hai mục cùng URL nguồn nhưng mỗi mục có ID và ghi chú riêng. Ở cả ba kênh, phiên bản chọn hai mục và hai ID nguồn: preview chỉ in URL một lần nhưng giữ cả hai ID, bản xuất khớp preview, snapshot duyệt giữ ghi chú của từng mục và bản lưu lịch sử giữ quan hệ mục/nguồn sau mở lại kho. Thử bỏ nguồn của một trong hai mục bị từ chối và không đổi phiên bản.
- Đây là kiểm thử service/SQLite với nguồn giả; chưa xác nhận mọi thay đổi nguồn hoặc thao tác giao diện cho trường hợp này. Không sửa mã ứng dụng hay đóng thêm gate.
- Bộ Python 248/248 đạt trên cùng mã ứng dụng trước khi bổ sung đối chiếu ghi chú trong test mới; sau bổ sung, chạy lại riêng test đó đạt. JavaScript gần nhất đạt 86/86 trên cùng mã ứng dụng.

## PUB-03 / POST-05: đối chiếu phạm vi đính chính — 07/11/2026

- Test `test_correcting_second_segment_keeps_first_segment_and_other_channel_unchanged` dùng hai đoạn cho từng phiên bản Threads/X và một Facebook đối chứng đã ghi nhận. Thử thay URL đoạn hai bằng URL đoạn một bị conflict và không đổi bản ghi/revision; thay bằng URL giả khác thì đoạn một giữ nguyên, đoạn hai cũ cùng lý do và số liệu được lưu trong lịch sử, lượt thay thế giữ đúng vị trí và bản duyệt. Đối chiếu sau mở lại kho cho thấy bản lưu và Facebook đối chứng không đổi. URL Threads được chuẩn hóa host theo hợp đồng hiện tại.
- Cùng với test ba nền tảng, test HTTP và các lượt UI đính chính/hủy/ghi lại ghi bên dưới, PUB-03 được đánh dấu hoàn tất **phạm vi chức năng**. Chưa kiểm thử mọi lỗi mạng hoặc hành vi URL thực tế; G5, BASE-03 và QA-02 vẫn mở. Không sửa mã ứng dụng hoặc tác động bài trên nền tảng.
- Bộ Python đầy đủ đạt 247/247 sau khi bổ sung test; lượt JavaScript gần nhất trên cùng mã ứng dụng đạt 86/86.

## APR-03 / TEXT-01 / QA-02: đối chiếu hộp sao chép ba kênh — 06/11/2026

- Trên trình duyệt tích hợp với kho giả hai mục, chuẩn bị sẵn ba bản đã duyệt: Facebook một đoạn có hai nguồn, Threads và X mỗi kênh hai đoạn có nguồn riêng. Trong một server fixture, thay riêng lời gọi clipboard của `app.js` bằng lỗi giả để mở hộp **Sao chép thủ công**. Đối chiếu cây accessibility: cả năm hộp hiện nội dung, xuống dòng, số thứ tự và URL giống ô bản duyệt tương ứng trên trang; nội dung thử có tiếng Việt và emoji. Với đoạn X thứ hai, Tab từ ô văn bản đến nút sao chép, Enter thử lại vẫn mở hộp với nội dung cũ và trả tiêu điểm về ô.
- Ở một lượt riêng không thay lời gọi clipboard, nút Facebook báo đã sao chép, nhưng công cụ đọc clipboard phiên trả chuỗi rỗng và không dán được bằng clipboard ảo. Vì vậy lượt đó **không chứng minh nội dung clipboard thực tế** và cũng chưa đủ để kết luận ứng dụng lỗi. Lượt giả lập kiểm tra nội dung hiển thị và bàn phím, không kiểm tra quyền clipboard thật, byte sao chép, mọi trình duyệt hay mọi tổ hợp Unicode. Không sửa mã ứng dụng hoặc đăng bài; APR-03 và QA-02 vẫn mở.
- Máy chủ và kho thử đã dừng và dọn; hồi quy gần nhất trên cùng mã ứng dụng là 246/246 Python và 86/86 JavaScript, xem mục bên dưới.

## BASE-03 / PUB-02 / QA-02: so trùng URL Facebook mã hóa — 06/11/2026

- Trước sửa, URL Facebook giả `/page/posts/%37%36%30%30%31` và `/page/posts/76001` có thể cùng được ghi nhận. Nay khóa đối chiếu giải mã một lần các ký tự URI không dành riêng theo [RFC 3986 §2.3](https://www.rfc-editor.org/rfc/rfc3986#section-2.3), sau đó áp dụng so không phân biệt hoa thường đã có. Khi chuỗi URL khác nhau nhưng khóa trùng, hệ thống chặn và yêu cầu đối soát; không tự sửa URL cũ. Không giải mã ký tự dành riêng hoặc giải mã hai lần.
- Test service tái hiện trước sửa, sau sửa kiểm tra ghi nhận, đính chính và hai chiều với bài cũ, giữ nguyên dữ liệu; test HTTP kiểm tra phản hồi 409 và đích đối soát. Trên trình duyệt tích hợp với hai phiên bản Facebook giả, xác nhận ghi URL dạng thường khi bản khác đã ghi URL mã hóa hiển thị cảnh báo có thể trùng và liên kết đối soát; ô nhập giữ URL, thống kê vẫn một đoạn. Không đăng hay truy cập bài Facebook thật.
- Hồi quy 246/246 Python và 86/86 JavaScript đạt. Đây là quy tắc so sánh URI, không xác minh các alias Facebook khác hoặc khẳng định hai URL cụ thể thực sự trỏ đến cùng bài; không tự rà hay hợp nhất các lượt đa kênh đã có. BASE-03, PUB-02 và QA-02 vẫn mở.

## APR-03 / APR-04 / QA-02: xem bản duyệt khi đang sửa — 06/11/2026

- Trước sửa, nút **Xem bản đã duyệt** vẫn có thể mở snapshot đã lưu khi nội dung trên trang đang sửa hoặc bắt đầu sửa trong lúc yêu cầu đang chờ. Sau sửa, nút kiểm tra trạng thái chưa lưu trước yêu cầu và khi nhận phản hồi; người dùng được nhắc lưu và kiểm tra lại. Mục **Xem bản lưu lịch sử** tiếp tục có nhãn lịch sử riêng.
- Test handler mới tái hiện lỗi trước sửa, sau sửa thử phần chưa lưu từ đầu, sửa khi phản hồi chậm và trường hợp không sửa; test hiện có thử đổi phiên bản khi chờ vẫn đạt. Trên trình duyệt tích hợp với một bản X giả đã duyệt, hộp mở bình thường khi chưa sửa; sau sửa đoạn chưa lưu, bấm nút hiện cảnh báo và giữ văn bản đang nhập. Tab từ nút xem bản duyệt đi đến nút xem lịch sử. Lượt UI không trì hoãn phản hồi; nhánh này được thử ở handler. Ô đoạn đã duyệt trên trang vẫn là văn bản có thể tự chọn và sao chép, không kiểm tra lại khi dùng Ctrl+C trực tiếp.
- Hồi quy sau sửa: 244/244 Python, 86/86 JavaScript, `node --check` và `git diff --check` đạt. Đây là một kênh và một lượt giao diện trên kho giả; APR-03/04 và QA-02 tổng thể vẫn mở.

## PUB-04 / POST-06: số liệu và thống kê ba kênh — 06/11/2026

- Test `test_three_channel_metrics_and_dashboard_remain_separate_through_correction_and_archive` tạo hai bản tin, ba phiên bản thuộc bản tin thứ nhất và ghi nhận ba URL giả. Thống kê là hai bản tin, ba phiên bản, một bản tin có ghi nhận và ba đoạn; số liệu ba publication có thời điểm riêng, phân biệt 0 và `null`. Đính chính Facebook giữ số liệu ở lượt cũ và không gắn sang URL thay thế; hai kênh khác không đổi. Sau lưu trữ và mở lại kho, số liệu và thống kê vẫn giữ; hủy lần lượt ba ghi nhận làm số đoạn còn 2 → 1 → 0, số bản tin có ghi nhận còn 0 khi không còn đoạn hiệu lực, trong khi số liệu lịch sử vẫn giữ.
- Test HTTP hiện có kiểm tra giá trị sai, `null`, retry và lịch sử; các lượt UI trước đã thử nhập số liệu X, Facebook/Threads và đính chính Facebook trên kho giả. PUB-04 được đánh dấu hoàn tất **phạm vi chức năng**. Không tự lấy hoặc xác minh số liệu trên nền tảng; chưa thử mọi đầu vào, lỗi kết nối hay toàn bộ QA giao diện. G5 và QA-02 vẫn mở.
- Toàn bộ 244 test Python đạt sau khi bổ sung test này; mã ứng dụng không đổi. Lượt JavaScript gần nhất trên cùng mã ứng dụng đạt 85/85, như ghi bên dưới.

## DIG-04 / APR-04 / QA-02: kết quả clipboard đến muộn — 06/11/2026

- Kết quả sao chép đến muộn chỉ mở lại hộp sao chép thủ công hoặc báo thành công nếu hộp và ngữ cảnh vẫn còn phù hợp; không thể thu hồi một thao tác ghi clipboard đã bắt đầu. Test handler tái hiện trước sửa và sau sửa bao phủ gói tư liệu, bản duyệt và bài cũ; mỗi loại thử đóng hoặc thay hộp, với kết quả thành công hoặc bị từ chối.
- Trên trình duyệt tích hợp và kho giả, clipboard được thay bằng hàm giả từ chối. Thử lại sao chép gói, giữ kết quả clipboard 90 giây, đóng hộp và mở lịch sử bản tin; sau thời gian chờ, tiêu đề, nội dung lịch sử và tiêu điểm vẫn ở hộp mới. Đây là một lịch trình UI với clipboard giả, chưa kiểm tra mọi lịch trình hoặc clipboard hệ điều hành.
- Sau sửa, toàn bộ 243 test Python, 85 test JavaScript, `node --check` và `git diff --check` đạt. QA-02 và APR-04 vẫn mở; các kết quả không chứng minh mọi tình huống đồng thời hay trình duyệt.

## BASE-03: đối chiếu bổ sung bộ đếm trên Edge — 06/11/2026

- Trong ô soạn Threads, 501 chữ `a` hiện −1; 499 chữ `a` và `😀` hiện 0; 499 chữ `a` và `e` + dấu sắc tổ hợp hiện −1. Mẫu 470 chữ `a`, một dấu cách và `https://example.com/story-1234567890` hiện −7, tương ứng 507 điểm mã. Đây là quan sát các mẫu cụ thể, phù hợp cách ước lượng điểm mã của policy v6, không chứng minh mọi trường hợp.
- Trong ô soạn X của tài khoản đang dùng, 281 chữ `a` hiện −1; 279 chữ `a` và `😀` hiện −1; 279 chữ `a` và `中` hiện −1; 279 chữ `a` và `e` + dấu sắc tổ hợp hiện 0. Mẫu 250 chữ `a`, một dấu cách và URL trên hiện còn 6, tương ứng URL có trọng số 23. Kết quả phù hợp các quy tắc cục bộ cho các mẫu này; không suy rộng sang mọi URL, emoji hoặc loại tài khoản.
- Đã xóa văn bản mẫu trong cả hai ô soạn, gỡ bản xem trước URL trên Threads và không đăng bài. BASE-03 vẫn mở; tiếp tục đối chiếu bộ đếm trên nền tảng khi sử dụng.

## APR-01 / APR-02: đối chiếu chức năng duyệt và phạm vi hủy duyệt — 06/11/2026

- APR-01: đối chiếu `approve_variant`, `approval_snapshot` và các test service/HTTP về điều kiện nội dung, nguồn, checklist, khẳng định, hash trích đoạn, policy, snapshot và xuất. Các lượt UI kho giả trước đó đã duyệt các kênh và thử chặn ghi chú/hash; chi tiết ở các mục bên dưới.
- APR-02: test mới `test_variant_edits_invalidate_only_the_changed_channel` thử lần lượt đổi tên đích, chữ, lựa chọn nguồn và thứ tự đoạn của các phiên bản Threads đã duyệt. Mỗi lần phiên bản sửa về nháp, bỏ checklist và chặn xuất; đối chứng Facebook đã duyệt và X đã ghi nhận giữ nguyên phiên bản và bản xuất/snapshot, kể cả sau mở lại kho. Test có sẵn kiểm tra sửa bản tin gốc reset biến thể chưa khóa, giữ snapshot đã ghi nhận; policy/renderer mới yêu cầu kiểm tra lại. Lưu không đổi vẫn giữ bản duyệt.
- Nhóm 11 test Python liên quan và toàn bộ 243 test Python đã chạy lại trên mã ứng dụng ở commit `cba92b6` và đạt. Hai mục được đánh dấu hoàn tất **phạm vi chức năng**; chưa kiểm tra mọi lịch trình đồng thời, trình duyệt hoặc chính sách nền tảng. APR-03/04, gate G4, BASE-03 và QA-02 vẫn mở. Các ghi chú cũ nêu APR-01/02 đang làm phản ánh thời điểm kiểm tra tương ứng.

## FMT-03 / FMT-04: đối chiếu hoàn tất phạm vi chức năng — 06/11/2026

- FMT-03: test chia theo câu/dòng trống kiểm tra giữ nguyên văn bản biên tập, URL, emoji, ID mục/nguồn và đánh số qua 9→10; test biên 20/21 đoạn kiểm tra từ chối không lưu dở. Test HTTP chia, lưu, duyệt và so từng đoạn preview/export/snapshot/tệp cho X và Threads. Các lượt UI kho giả đã thử X chia/lưu/tải lại, Threads chia/lưu/duyệt, và trường hợp ranh giới dòng trống. Đoạn không chia an toàn vẫn yêu cầu người dùng biên tập; bản xuất bỏ khoảng trắng đầu/cuối từng đoạn như hướng dẫn.
- FMT-04: test handler kiểm tra hủy/xác nhận bỏ đoạn và ngữ cảnh nội dung hoặc nguồn thay đổi; UI kho giả đã thử hủy, sửa, xác nhận lại, lưu và tải lại. Preview trên UI bản tin ba mục nêu hai mục bị lược và nguồn của mục còn lại; test HTTP đối chiếu ID mục bị lược, test handler kiểm tra cảnh báo khi bản tin đang hiển thị cũ. Sáu test Python và ba test JavaScript liên quan đã chạy lại trên commit `7adb0c0`, đều đạt.
- Hai mục được đánh dấu hoàn tất **phạm vi chức năng** theo policy hiện tại, tương tự FMT-01; các lượt UI và fixture không bao phủ mọi trình duyệt, nội dung Unicode, lỗi mạng hoặc thay đổi policy. Bộ đếm Threads vẫn là ước lượng; BASE-03, FMT-02, gate G3 và QA-02 vẫn mở. Các mục trước đây ghi FMT-03/04 đang mở phản ánh thời điểm của từng lượt thử.

## BASE-03 / PUB-01: hướng dẫn liên kết chia sẻ Threads — 06/11/2026

- Trên Threads web đã đăng nhập, menu chia sẻ của một bài công khai đưa một liên kết `/share/...` vào tùy chọn email. Mở liên kết đó trong trình duyệt dẫn tới trang bài dạng `/@tên/post/mã` có query `xmt`. Đây là một ví dụ quan sát được, không khẳng định mọi liên kết chia sẻ có cùng hành vi; không gửi email, đăng hoặc ghi nhận bài thật. Thao tác sao chép trong menu không đọc được clipboard phiên nên không kết luận nội dung của nút sao chép.
- Ứng dụng tiếp tục từ chối URL `/share/{mã}` thay vì tự truy cập mạng hoặc suy luận bài đích, nhưng nay nêu cách tự mở và lấy URL bài. Test service chặn kết nối mạng, kiểm tra lỗi, không tạo bản ghi hay đổi phiên bản; test HTTP kiểm tra lỗi 400, giữ phiên bản, lịch sử và danh sách, sau đó URL bài giả được ghi với cùng key. Một lượt trình duyệt trên kho giả hiện đúng thông báo sau xác nhận; máy chủ thử dừng trước khi đối chiếu kho trong lượt UI nên bằng chứng không ghi dữ liệu dựa trên test service/HTTP. BASE-03 và QA-02 vẫn mở.
- Hồi quy trên mã sau sửa: Python 242/242 và JavaScript 84/84 đạt; kiểm tra URL hợp lệ và alias Threads hiện có đạt cả trước và sau sửa.

## BASE-03 / TEXT-03: mẫu biên trên Threads và X — 06/11/2026

- Sau khi người dùng đăng nhập Edge, thử trực tiếp trong ô soạn Threads: `a` lặp 488 lần cùng `e` + dấu sắc tổ hợp và `🫱🏽‍🫲🏻🇻🇳🧑‍💻` (500 điểm mã) hiện còn 0; thêm `a` hiện −1 và nút thêm vào thread bị vô hiệu. Mẫu `a` lặp 450 lần, dấu cách và URL `https://example.com/` + 29 chữ `b` cũng hiện 0; thêm `b` vào URL hiện −1. Bộ đếm Threads v6 trả 500/501 tương ứng cho hai mẫu.
- Trong ô soạn X, `a` lặp 249 lần cùng chuỗi Unicode trên, dấu cách và URL mẫu đó hiện còn 0; thêm `a` vào cuối URL vẫn còn 0; thêm dấu cách rồi `a` ngoài URL hiện −2, xóa chữ `a` cuối còn −1 và nút đăng bị vô hiệu. Bộ đếm ứng dụng trả lần lượt 280, 280, 282 và 281. Các ô soạn đã xóa nội dung thử, bản xem trước liên kết Threads được gỡ, không đăng bài. `test_composer_observed_mixed_unicode_and_long_url_boundaries` lưu lại các mẫu; test conformance 11/11 đạt. Những quan sát này không đặc tả đầy đủ Unicode, URL, phiên bản ứng dụng hoặc mọi loại tài khoản; Threads vẫn là ước lượng và BASE-03 còn mở.
- Toàn bộ Python đạt 240/240 trên cùng mã ứng dụng; lượt chạy bắt đầu trước khi đổi ký tự thêm vào URL Threads trong test từ `a` thành đúng `b` đã quan sát. Sau chỉnh test, chạy lại riêng nhóm conformance đạt 11/11; không thay đổi mã ứng dụng.

## FMT-03 / TEXT-01 / QA-02: chia bốn đoạn Threads — 06/11/2026

- Trên trình duyệt tích hợp với kho giả hai mục và bản nháp Threads chuẩn bị sẵn, đề xuất chia hai đoạn dài thành bốn đoạn. Trước khi lưu, kho vẫn có hai đoạn ở revision 2; xem trước hiện 1/4–4/4, mỗi đoạn 318/500 và nguồn thứ nhất cho hai đoạn đầu, nguồn thứ hai cho hai đoạn cuối. Lưu, xác nhận checklist và duyệt qua UI: bốn ô đầu ra đã duyệt hiển thị số thứ tự và nguồn tương ứng như xem trước; đọc kho xác nhận revision 5, trạng thái approved và quan hệ mục/nguồn của bốn đoạn. Không đăng hoặc ghi nhận URL.
- Đây là một fixture chuỗi ASCII và hai URL giả; chưa đối chiếu clipboard/tệp trong lượt này, không chứng minh bộ đếm Threads khớp mọi chuỗi hoặc toàn bộ QA. Các gate vẫn mở.

## PUB-02 / PUB-03 / QA-02: thông báo tải lại đến muộn — 06/11/2026

- Sau khi ghi nhận hoặc đính chính, giao diện báo ngay đã lưu và đang tải lại. Trước sửa, kết quả tải lại đến muộn vẫn có thể hiển thị khi người dùng đã chuyển bản tin, phiên bản hoặc có lượt tải lại ghi nhận mới hơn. Nay kết quả muộn chỉ được thông báo nếu lượt đó vẫn mới nhất và trang, bản tin, phiên bản vẫn là ngữ cảnh lúc bắt đầu tải. Đây không hủy request hay thay thế việc đối chiếu lịch sử khi kết quả ghi chưa rõ.
- Test handler tái hiện thông báo cũ ghi đè trước sửa; sau sửa thử đổi bản tin, đổi phiên bản và hai lượt tải hoàn thành ngược thứ tự. Các test lỗi tải trong cùng ngữ cảnh vẫn đạt; JavaScript đầy đủ 84/84. Trình duyệt tích hợp trên kho giả ghi nhận một URL X, chuyển sang Cách sử dụng trong lúc tải phiên bản chờ; khi trả lỗi SQLite giả, không hiện thông báo lỗi cũ tại trang đó. Kiểm tra kho có một ghi nhận hiệu lực. Đây là một lịch trình UI và lỗi tiêm, không phải lỗi mạng thật hoặc kiểm tra mọi thao tác; QA tổng thể vẫn mở.

## FMT-04 / QA-02: xác nhận bỏ đoạn — 06/11/2026

- Trình duyệt tích hợp với SQLite giả, một bản nháp X có hai đoạn và một nguồn: mở xác nhận bỏ đoạn 2 rồi hủy, hai đoạn vẫn còn. Mở lại xác nhận, sửa nội dung đoạn 2 rồi bấm xác nhận cũ: ứng dụng báo đoạn đã thay đổi và giữ cả hai đoạn. Mở xác nhận lần nữa rồi đồng ý: đoạn 2 biến mất trên trang, tiêu điểm về đoạn 1. Trước khi lưu, kho vẫn có hai đoạn ở revision 2; sau **Lưu phiên bản**, kho có một đoạn ở revision 3. Tải lại trang sau khi lưu và mở phiên bản: đoạn 1 cùng lựa chọn mục/nguồn còn hiển thị.
- Đây là một luồng trên trình duyệt tích hợp và kho tạm; không kiểm tra mọi kênh, thay đổi nguồn trong lúc xác nhận, lỗi mạng hay trình đọc màn hình. Không thực hiện kiểm tra rời trang/tải lại khi có nội dung chưa lưu mà người dùng đã chọn để sau. QA tổng thể và FMT-04 vẫn theo dõi trong kế hoạch.

## BASE-02: định danh mục và nguồn trong đoạn qua HTTP — 06/11/2026

- Trên hai bản tin trong kho giả, thử `save`, `preview`, `split` với mục thuộc bản tin khác, mục trùng, ID boolean/số thực/chuỗi/vượt 64-bit, nguồn thuộc bản tin khác và nguồn trùng. Mỗi yêu cầu trả HTTP 400; hai bản tin, phiên bản và lịch sử của bản tin đang sửa không đổi. Cùng ba thao tác chấp nhận đoạn có ID hợp lệ. Bộ Python đầy đủ đạt 239/239. Kiểm thử này bổ sung bằng chứng về quan hệ mục/nguồn trong payload, chưa bao phủ mọi trường, mọi lỗi hoặc toàn bộ hợp đồng API; BASE-02 vẫn mở.

## QA-02: bố cục checkbox — 06/11/2026

- Trên Edge ở lượt kiểm tra đính chính trước, ô checkbox trong biểu mẫu bản tin có chiều rộng kéo theo quy tắc chung của ô nhập liệu; dấu chọn nằm xa nhãn và phần chữ bị thu hẹp. Bổ sung CSS cho checkbox với kích thước cố định và không co giãn trong hàng, không đổi handler hoặc dữ liệu.
- JavaScript 83/83 đạt trước và sau sửa CSS; `git diff --check` đạt. Trên Edge với kho giả, ô hiện bản tin lưu trữ và hai ô xác nhận trong mục bản tin nằm cạnh nhãn, chữ không bị ép hẹp. Nhấp chọn ô lưu trữ rồi nhấn Space bỏ chọn; dùng Tab từ ô nguồn tới ô đối chiếu khẳng định, thấy viền tiêu điểm và dùng Space bật/tắt. Kiểm tra lại kho giả không có xác nhận nào được lưu. Phạm vi này chưa bao gồm mọi màn hình, kích thước và trình đọc màn hình; QA-02 tổng thể vẫn mở.

## PUB-03 / QA-02: đính chính ba kênh và tiêu điểm sau lưu — 06/11/2026

- Trên Edge với kho giả có ba phiên bản một đoạn được duyệt, ghi nhận và gắn số liệu bằng service: đính chính URL Facebook `1001` sang `1002`, hủy lượt `1002` rồi ghi lại `1001` qua giao diện. Tổng số đoạn hiệu lực hiển thị 3 → 2 → 3. Đọc lại kho xác nhận hai lượt Facebook trước giữ lịch sử và số liệu gốc 100 lượt xem/0 lượt thích, lượt ghi lại hiệu lực; snapshot ba kênh cùng publication/số liệu Threads và X không đổi. Đây là URL và dữ liệu giả, không kiểm tra bài thật hay tất cả lỗi mạng.
- Trước sửa, lưu đính chính bằng Enter làm mất tiêu điểm khỏi vùng biên tập khi giao diện dựng lại. Sau sửa, nếu nút lưu đang có tiêu điểm khi bắt đầu thao tác, giao diện yêu cầu trả tiêu điểm về ô chọn phiên bản sau khi phần đó được dựng lại; chỉ thực hiện nếu vẫn ở cùng bản tin và tiêu điểm hiện là `body`. Nếu một phần tử khác trong trang đang có tiêu điểm thì không chuyển tiêu điểm. Trên cùng kho giả sau khi tải mã mới, đính chính Facebook `1001` sang `1003` bằng Enter: viền tiêu điểm hiện tại ô chọn phiên bản; Tab tiếp đến ô nền tảng phiên bản mới.
- Test handler tái hiện trước sửa, sau sửa kiểm tra yêu cầu khôi phục đối với thao tác có và không có tiêu điểm; test chọn phiên bản hiện có kiểm tra không giành tiêu điểm đã chuyển đi. Hồi quy 238/238 Python, 83/83 JavaScript và `node --check` đạt. Lượt UI không kiểm tra trình đọc màn hình, mọi kênh hoặc các tình huống lỗi tải phiên bản; QA-02 tổng thể vẫn mở. Kho và server thử đã dọn.

## APR-03 / APR-04 / QA-02: sao chép lại khi chuyển hộp bản duyệt — 06/11/2026

- Trước sửa, nếu yêu cầu sao chép lại của hộp A còn chờ rồi đóng hộp và mở hộp B, nút sao chép trong B vẫn bị khóa theo yêu cầu A. Nay mở hộp mới đặt lại trạng thái nút; phản hồi cũ chỉ được mở khóa nút khi hộp của nó vẫn là hộp hiện tại.
- Test handler tái hiện lỗi trước sửa và giữ đồng thời yêu cầu A và B: hộp B mở được nút riêng, sau khi bắt đầu yêu cầu B thì kết thúc A không mở khóa nhầm; B kết thúc mới mở khóa. Hồi quy 238/238 Python, 82/82 JavaScript và `node --check` đạt.
- Trên trình duyệt tích hợp và kho giả hai phiên bản đã duyệt X/Threads, giả lập clipboard từ chối: giữ phản hồi thử lại X, đóng hộp và chuyển sang Threads. Trước sửa nút sao chép hộp Threads bị khóa; sau sửa nút khả dụng khi X còn chờ. Dùng Tab đặt tiêu điểm vào nút, trả phản hồi X: hộp vẫn có nội dung và nguồn Threads, tiêu điểm còn trên nút. Bộ đếm giả ghi đúng hai lần gọi clipboard ban đầu, không có lần bổ sung của yêu cầu X cũ. Đây là một lịch trình UI dùng clipboard giả, không kiểm tra clipboard hệ điều hành; hai yêu cầu thử lại cùng chờ được kiểm tra ở handler. Server/kho thử đã dọn; QA-02 và APR-04 tổng thể vẫn mở.

## BASE-03 / TEXT-03: bổ sung bộ đối chiếu trọng số X — 06/11/2026

- Tải lại `validate.yml` của twitter-text tại commit `30e2430d90cff3b46393ea54caf511441983c260`, kiểm tra SHA-256 khớp nguồn đã ghim, chuyển toàn bộ 20 mẫu `WeightedTweetsCounterTest` sang JSON và lưu nguồn/giấy phép tại `tests/fixtures/TWITTER-TEXT-README.md`. Test mới đối chiếu kết quả bộ đếm hiện tại: 18 mẫu khớp trọng số và tính hợp lệ gốc. Hai mẫu chuỗi emoji phức hợp có kỳ vọng upstream cũ 16 và 9, còn cấu hình hiện tại tính 7 và 4 do nhận diện cụm emoji; test giữ và kiểm tra riêng cả hai kỳ vọng. Các trường chỉ vị trí không được chuyển vào fixture này.
- Đã đối chiếu lại [tài liệu X](https://docs.x.com/fundamentals/counting-characters) về trọng số, emoji, URL 23 và NFC. Trang [tài liệu tạo bài Threads](https://developers.facebook.com/documentation/threads/posts) trả 429; [Meta](https://about.fb.com/news/2025/09/attach-text-threads-posts-share-longer-perspectives/) mô tả tệp văn bản đính kèm riêng nhưng không đặc tả phép đếm Unicode. Trên Edge, Threads và X đều hiện màn hình đăng nhập, nên không có lượt đo composer mới hoặc bài đăng; kết quả thử ngày trước được giữ nguyên phạm vi.
- Bộ fixture là ví dụ tại một commit, không chứng minh mọi chuỗi Unicode, URL hoặc hành vi composer hiện tại. `test_social_conformance.py` đạt 10/10, toàn bộ Python 238/238; không đổi thuật toán hay policy, BASE-03 vẫn mở và Threads vẫn là ước lượng.

## DIG-04 / QA-02: đóng hộp sao chép khi thử lại đang chờ — 06/11/2026

- Trên trình duyệt tích hợp với một bản tin và nguồn giả, server thử cung cấp bản `app.js` thay riêng lời gọi clipboard bằng hàm giả luôn báo từ chối và ghi số lần gọi. Lượt đầu mở hộp sao chép thủ công; bấm sao chép lại, giữ phản hồi gói tư liệu thứ hai rồi đóng hộp. Khi trả phản hồi, hộp vẫn đóng và tiêu điểm trở lại nút gói tư liệu. Bộ đếm server ghi hai lượt lấy gói nhưng chỉ một lần gọi clipboard giả, tức lượt thử lại không gọi clipboard sau khi hộp đóng.
- Đây là một luồng gói tư liệu với clipboard bị giả lập từ chối, không phải kiểm tra quyền hoặc nội dung clipboard hệ điều hành; không thử các hộp xuất bản duyệt, thay nội dung hoặc mở hộp khác khi đang chờ. Test handler `fallback packet retry cannot copy after its dialog closes while waiting` bổ trợ ở mức DOM giả. Không sửa mã ứng dụng trong lượt UI; kho và server thử đã dọn. QA-02 tổng thể vẫn mở.

## APR-04 / QA-02: phản hồi danh sách đến sai thứ tự — 06/11/2026

- Khi nhiều lượt tải danh sách chồng nhau, chỉ lượt được bắt đầu sau cùng được cập nhật danh sách, thống kê và cảnh báo trùng. Lỗi của lượt đã bị thay thế cũng không hiện đè lên kết quả mới; lỗi lượt mới nhất vẫn được báo. Khi tải lại sau ghi nhận bị lượt khác thay thế, không thông báo lượt cũ đã tải thành công.
- Test DOM giả tái hiện trước sửa phản hồi cũ ghi đè tiêu đề mới; sau sửa kiểm tra cả kết quả cũ, lỗi cũ và lỗi lượt mới nhất. Test riêng tái hiện thông báo hoàn tất sai khi lượt tải bị thay thế. Toàn bộ JavaScript 81/81 và `node --check` đạt sau sửa; Python 237/237 đạt trên cùng mã backend, trước bổ sung điều kiện thông báo JavaScript cuối cùng.
- Trên trình duyệt tích hợp với kho giả, giữ phản hồi danh sách cũ, đổi tiêu đề bản tin trong kho thử, chuyển Cách sử dụng rồi quay lại để tải danh sách mới. Sau khi thả phản hồi cũ, tiêu đề và revision mới vẫn hiện. Lượt thứ hai đưa tiêu điểm bằng Tab tới nút bản tin mới: sau khi thả phản hồi cũ, tiêu điểm vẫn ở nút đó. Server và kho thử đã dọn; chưa thử mọi kiểu lỗi, mọi lịch trình hoặc QA bàn phím tổng thể.

## PUB-02 / PUB-03 / QA-02: tải lại sau ghi nhận hoặc đính chính — 06/11/2026

- Sau khi lưu thành công, giao diện báo ngay kết quả và mở khóa trong khi tải lại danh sách và phiên bản. Nếu tải lại thất bại, thông báo nêu rõ phần chưa tải và hướng dẫn mở lại kiểm tra lịch sử. Đây là xử lý kết quả tải lại, không tự ghi thêm hay gửi lại thao tác.
- Test handler bao phủ ghi nhận và đính chính khi lỗi danh sách, phiên bản hoặc cả hai; test riêng giữ cả hai phản hồi đang chờ và xác nhận vùng biên tập được mở khóa. Trường hợp lỗi phiên bản đã được tái hiện trước khi sửa. Hồi quy 237/237 Python, 79/79 JavaScript; `node --check` đạt.
- Trên trình duyệt tích hợp với kho giả, ghi nhận một URL X giả, giữ chậm hai yêu cầu tải lại rồi mở được trang Cách sử dụng. Sau khi cho cả hai yêu cầu trả lỗi, giao diện báo rõ cả danh sách và phiên bản chưa tải; đọc kho thấy một ghi nhận hiệu lực với một sự kiện `reported`. Đây là lỗi được tiêm, không phải lỗi mạng thật; lượt UI chỉ thử một kênh và một đường ghi nhận, không thử đính chính hoặc mọi lịch trình đồng thời. Kho thử đã dọn; không đăng bài. QA-02 và các cổng phát hành liên quan vẫn mở.

## PUB-02 / PUB-03 / QA-02: đã lưu nhưng tải danh sách thất bại — 06/11/2026

- Trước sửa, sau khi server xác nhận ghi nhận hoặc đính chính thành công, lỗi tải lại danh sách chỉ hiện lỗi chung, dễ khiến người dùng tưởng chưa lưu. UI nay báo rõ thao tác đã lưu nhưng danh sách chưa tải lại được và hướng dẫn mở lại kiểm tra lịch sử. Nếu phản hồi ghi chưa rõ, thông báo đối soát cũ vẫn được giữ; thay đổi này không tự gửi lại hoặc ghi thêm.
- Test handler tái hiện lỗi tải danh sách sau phản hồi thành công cho cả hai thao tác và kiểm tra thông báo phân biệt với kết quả chưa rõ. Test retry cùng mã, ghi nhận đã hủy và lỗi đính chính vẫn đạt. Hồi quy 237/237 Python, 78/78 JavaScript; `node --check` đạt.
- Trên trình duyệt tích hợp, server kho giả được tiêm lỗi một lần ở bước tải thống kê sau ghi: ghi nhận URL X giả và đính chính URL Threads giả đều hiện thông báo đã lưu nhưng chưa tải lại danh sách. Đọc lại kho thấy một ghi nhận X hiệu lực; Threads giữ lượt cũ với sự kiện đính chính và lượt thay thế hiệu lực. Đây là hai nhánh lỗi có tiêm, không phải lỗi mạng thật; chưa thử mọi kênh hoặc lỗi tải vùng chi tiết. Server và kho thử đã dọn, không đăng bài.

## DOC-01 / REL-01 / QA-01: đối chiếu tài liệu và hồi quy — 06/11/2026

- Trên mã `bf3be22`, chạy `python -B -m unittest discover -s tests -q` đạt 237/237 và `node --test tests/*.test.js` đạt 77/77. Các kiểm thử chạy với fixture; cần chạy lại sau thay đổi chức năng và trước phát hành.
- Đã đối chiếu hướng dẫn và kiến trúc với luồng giữ giá trị biểu mẫu, xem trước và sao chép hiện tại; cập nhật bảng nghiệm thu, số hồi quy, liên kết từ README và các giới hạn còn mở. Kiểm tra tĩnh tám tài liệu liên quan thấy 61 liên kết tới tệp cục bộ có đích tồn tại; không kiểm tra nội dung từng đích, neo trong trang hoặc mọi URL bên ngoài bằng phép kiểm tra này.
- Đây chưa phải rà soát cuối trước phát hành: BASE-03 và QA-02 tiếp tục mở, người dùng chọn xem bộ mẫu v6 sau và chưa quyết định triển khai. DOC-01 và REL-01 chưa đóng; không nâng cấp kho vận hành hoặc đăng bài.

## FMT-02 / APR-04 / QA-02: xem trước khi đoạn đang được sửa — 06/11/2026

- Trước sửa, phản hồi xem trước có thể hiển thị nội dung/nguồn cũ sau khi người dùng sửa đoạn trong lúc chờ. UI nay đối chiếu các đoạn và lựa chọn mục/nguồn với dữ liệu đã gửi; nếu khác, giữ biểu mẫu và yêu cầu xem trước lại. Các phản hồi xem trước, bản duyệt và lịch sử cũng không thay thế hộp khác đã mở trong lúc chờ.
- Test handler tái hiện trước sửa và kiểm tra sửa văn bản, đổi lựa chọn, mở hộp khác, cùng đường thành công khi không đổi. Trên trình duyệt tích hợp với kho giả X, giữ phản hồi A, sửa đoạn thành B rồi trả phản hồi: UI giữ B và báo xem trước lại; lần tiếp theo hiển thị B cùng nguồn giả. UI chỉ thử một đoạn và một thay đổi văn bản; đổi nguồn/hộp được kiểm thử bằng handler. Server và kho thử đã dọn, không đăng bài.
- Hồi quy 237/237 Python, 77/77 JavaScript; `node --check` đạt. Kiểm tra theo dữ liệu hiển thị tại lúc phản hồi, không chứng minh toàn bộ lịch trình đồng thời hoặc policy nền tảng. FMT-02, APR-04 và QA-02 tổng thể vẫn mở.

## APR-03 / APR-04 / QA-02: chuyển ngữ cảnh khi đang lấy nội dung — 06/11/2026

- Khi xem trước, xem bản đã duyệt hoặc lịch sử của phiên bản, UI kiểm tra bản tin, revision, phiên bản và vùng đang hiển thị trước/sau phản hồi; bản đã duyệt còn kiểm tra trạng thái phiên/kho. Nếu người dùng chuyển ngữ cảnh trong lúc chờ, không mở hộp cũ. Test handler tái hiện trước sửa việc đổi phiên bản vẫn mở bản A.
- Nút thử sao chép lại trong hộp thủ công của phiên bản và gói tư liệu kiểm tra hộp còn mở và vẫn là hộp cũ trước/sau phản hồi. Phiên bản còn kiểm tra bản tin/revision/kênh đang chọn và bản duyệt; gói tư liệu so cả nội dung với bản đã hiển thị. Lỗi từ thao tác cũ không ghi đè thông báo của hộp mới. Test handler tái hiện trước sửa việc đóng hộp hoặc đổi kênh trong lúc chờ vẫn sao chép, và kiểm tra gói đổi nội dung cùng revision bị từ chối.
- Trên trình duyệt tích hợp với kho giả hai kênh: giữ phản hồi xem bản duyệt X, chuyển sang Threads rồi trả phản hồi; Threads vẫn được chọn và hiện cảnh báo, không mở hộp X. Lượt thử không tạo được nhánh clipboard bị từ chối: nút báo sao chép thành công dù server thử gửi chính sách hạn chế clipboard. Do đó nhánh đóng hộp khi thử lại chỉ có bằng chứng handler, không tính là đã thử UI. Đã dừng và dọn kho giả, không đăng bài.
- Hồi quy 237/237 Python, 76/76 JavaScript, `node --check` đạt. Các kiểm tra thực hiện trước lời gọi clipboard, không thu hồi thao tác ghi clipboard đã bắt đầu, không ngăn dữ liệu thay đổi sau phản hồi, và không kiểm soát Ctrl+C trực tiếp. QA-02/APR-03/APR-04 tổng thể vẫn mở.

## FMT-02 / APR-02 / QA-02: giữ nguyên dữ liệu biểu mẫu đa kênh — 06/11/2026

- Trước sửa, trình duyệt chuẩn hóa CRLF/CR ở ô nhập có thể khiến lưu bản tin, mục hoặc phiên bản không sửa lại gửi chuỗi khác, làm mất kiểm chứng/duyệt; xem trước hoặc đề xuất chia cũng có thể dùng chuỗi khác. UI nay gửi lại chuỗi gốc khi giá trị hiển thị không đổi, gồm tiêu đề, lời mở/kết, mục, khẳng định, đích và đoạn; khi người dùng sửa, gửi giá trị mới.
- Khi lựa chọn mục/nguồn của đoạn không đổi, UI giữ nguyên cấu trúc và thứ tự lưu trước đó, kể cả `source_ids` vắng mặt với nghĩa dùng nguồn mặc định. Trước sửa, UI tự thay bằng danh sách tường minh hoặc đổi thứ tự, khiến một phiên bản được duyệt trở lại nháp khi lưu không sửa. Khi người dùng thay đổi lựa chọn, UI vẫn gửi danh sách mục/nguồn mới.
- Hai test handler tái hiện lỗi CRLF và khác thứ tự/nguồn mặc định trước sửa, sau sửa kiểm tra dữ liệu của lưu bản tin/mục, xem trước/chia/lưu phiên bản và các thay đổi thực tế. Hồi quy 237/237 Python, 73/73 JavaScript; `node --check` đạt.
- Trên trình duyệt tích hợp với kho giả gồm một mục và phiên bản X đã duyệt chứa CRLF/CR, không có `source_ids` tường minh: trước sửa phần nguồn, lưu phiên bản không sửa làm mất duyệt; sau sửa, lưu thông tin bản tin, mục và phiên bản vẫn giữ duyệt. Đọc kho xác nhận toàn bộ bản tin, phiên bản và bản xuất bằng trước thao tác. Lượt UI chỉ thử một cấu hình; thay thứ tự/nguồn và xem trước/chia được kiểm tra ở handler. Server và kho thử đã dọn; FMT-02, APR-02 và QA-02 tổng thể vẫn mở.

## APR-03 / QA-02: đối chiếu clipboard và tệp bài cũ — 06/11/2026

- Trên trình duyệt tích hợp với kho giả mới, một bài cũ được duyệt có nội dung chứa CRLF và CR. Mở bản xuất, bấm sao chép rồi đọc clipboard của chính phiên trình duyệt: chuỗi khớp chính xác bản xuất dự kiến, kể cả CRLF/CR và URL nguồn giả. Clipboard của phiên được đặt một chuỗi kiểm thử trước khi bấm để tránh nhầm với nội dung trước đó.
- Bấm tải `.txt`, lấy đường dẫn do trình duyệt trả về và so từng byte: tệp UTF-8 khớp bản xuất dự kiến 178 byte, bao gồm xuống dòng gốc. Server, SQLite giả và tệp tải thử đã được dọn; không có bài đăng. Đây là một bài cũ, một phiên trình duyệt và một tổ hợp CRLF/CR, không chứng minh mọi trình duyệt, clipboard hệ điều hành hay các luồng đa kênh. QA-02 và APR-03 tổng thể vẫn mở.
- Lượt trước dùng phím dán qua công cụ đã nhận nội dung khác; lượt này đọc clipboard phiên bằng API của trình duyệt sau khi bấm nút. Không kết luận nguyên nhân của sự khác biệt giữa hai lượt.

## APR-02 / QA-02: lưu bài cũ có xuống dòng CRLF/CR — 06/11/2026

- Trước sửa, HTML input/textarea có thể hiển thị giá trị đã bỏ hoặc chuẩn hóa CR/LF; lưu biểu mẫu dù không sửa đã gửi giá trị khác, có thể hủy duyệt và làm mất dấu vết trích đoạn nguồn. Khi giá trị hiển thị không đổi, UI nay gửi lại chuỗi gốc theo từng trường; khi thực sự sửa thì gửi giá trị mới. Không thay đổi dữ liệu đã lưu hoặc quy tắc server.
- Test handler mô phỏng cả input đơn dòng và textarea, bao gồm body, góc nhìn, tiêu đề/Page và ghi chú nguồn; tái hiện trước sửa và kiểm tra sau sửa giữ giá trị gốc, evidence, đồng thời vẫn gửi nội dung khi thực sự sửa. Hồi quy 237/237 Python, 71/71 JavaScript.
- Trên trình duyệt tích hợp, kho giả có body, góc nhìn và ghi chú nguồn chứa CRLF/CR: mở bài đã duyệt và bấm lưu mà không sửa. UI vẫn hiện đã duyệt; đọc lại kho thử xác nhận các trường biên tập, checklist, hash và bản xuất không đổi, revision tăng từ 4 lên 5 theo hành vi lưu hiện tại. Chưa thử mọi trường hoặc tình huống biên qua UI.
- Sau đó bấm sao chép: UI báo thành công, nhưng dán bằng thao tác bàn phím của công cụ điều khiển đưa ra nội dung clipboard khác, không đối chiếu được với bản xuất. Chưa xác định được nguyên nhân; không tính lượt này là kiểm thử clipboard đạt. Server và kho thử đã dừng/dọn. QA-02 và APR-02 tiếp tục mở.

## APR-03 / QA-02: xuống dòng bài cũ trong hộp xuất — 06/11/2026

- Sau thay đổi đối chiếu bản xuất, bài cũ chứa CRLF hoặc CR có thể bị từ chối sai: `textarea` hiển thị chúng thành LF, còn dữ liệu duyệt giữ nguyên. UI nay so với dạng hiển thị chuẩn hóa, nhưng vẫn sao chép/tạo tệp từ chuỗi gốc được đối chiếu với server.
- Test handler mô phỏng textarea chuẩn hóa CRLF và CR: thất bại trước sửa, sau sửa kiểm tra chuỗi sao chép và Blob giữ nguyên xuống dòng gốc; nếu nội dung ô thay đổi thì chặn cả hai thao tác. Test bổ sung kiểm tra clipboard bị từ chối, nút thử lại chặn khi duyệt đổi và sao chép nguyên chuỗi khi hợp lệ. Test cũ tiếp tục kiểm tra khi bản duyệt hoặc kho thay đổi. Hồi quy 237/237 Python và 70/70 JavaScript.
- Trên trình duyệt tích hợp với kho giả có cả CRLF và CR, mở bản duyệt rồi bấm sao chép và tải: không hiện cảnh báo sai trong hộp. Lượt này chưa đọc lại clipboard hay tệp đã tải trên trình duyệt; bằng chứng giữ byte nằm ở test handler. Đã dừng và dọn kho thử; QA-02 và APR-03 tổng thể vẫn mở.

## APR-03 / QA-02: bản xuất bài cũ khớp bài được chọn — 06/11/2026

- Trước sửa, khi yêu cầu lấy bài A bị chậm rồi chọn B, hộp có thể ghép nội dung A với tên Page và ID của B. Test handler tái hiện lỗi trước sửa; sau sửa UI đối chiếu ID, revision và Page trước/sau khi lấy dữ liệu. API mới trả nội dung cùng thông tin duyệt từ một bản ghi SQLite đã đọc; API tải cũ vẫn giữ nguyên nội dung và tên tệp.
- Khi bấm sao chép hoặc tải trong hộp, UI lấy lại bản duyệt và so với nội dung đang hiển thị, kiểm tra bài đang chọn, thay đổi chưa lưu và trạng thái phiên/kho. Tệp tạo từ chính chuỗi đã đối chiếu; lỗi tải hoặc sao chép hiển thị trong hộp. Test handler kiểm tra bản duyệt đổi, phiên/kho không xác định, tệp và khả năng giữ bản sao thủ công; test HTTP kiểm tra xác thực, bản chưa duyệt, metadata, nội dung UTF-8 khớp API cũ và từ chối sau khi sửa.
- Trên trình duyệt tích hợp, dùng hai bài giả và trì hoãn phản hồi A: chọn B trước khi phản hồi A về, UI giữ B, không mở hộp và báo bài thay đổi. Một lượt khác mở A rồi sửa dữ liệu giả phía server: sao chép bị từ chối; sau lần nạp lại và thử tương tự, nút tải cũng hiện lỗi trong hộp. Server và kho thử đã dừng, dọn; không đăng bài. Chưa đối chiếu clipboard hoặc tệp tải bằng trình duyệt ở lượt này; test handler kiểm tra chuỗi và tên tệp.
- Hồi quy 237/237 Python, 68/68 JavaScript. Kiểm tra lại chỉ xác nhận dữ liệu tại thời điểm phản hồi, không ngăn sửa sau phản hồi hoặc thao tác Ctrl+C trực tiếp trong ô; client/đường dẫn tải cũ vẫn có hợp đồng cũ. QA-02/APR-03 tổng thể vẫn mở.

## FMT-03 / TEXT-04: chia đoạn qua dòng trống — 06/11/2026

- Trước sửa, hai đoạn dài không có dấu câu có thể bị báo không chia được nếu dòng trống chứa dấu cách/tab hoặc dùng hai CRLF. Bản sửa nhận diện dòng trống với LF, CRLF, CR và một số cách kết hợp, kể cả khoảng trắng trên dòng trống; không cắt giữa CR và LF. Đây là thay đổi đề xuất chia, không đổi renderer, policy hay snapshot đã duyệt.
- Test `test_split_paragraphs_with_whitespace_and_windows_line_endings` tái hiện lỗi trước sửa; sau sửa kiểm tra sáu dạng ranh giới trên X và Threads, giữ nguyên toàn bộ chuỗi trong các ô biên tập, không cắt CRLF, giữ URL, emoji ghép, mục và nguồn; preview hợp lệ. Một xuống dòng CRLF đơn không bị coi là dòng trống và câu quá dài vẫn yêu cầu tự sửa. Tám test chia đoạn hiện có đạt.
- Trên trình duyệt tích hợp, kho giả X với hai đoạn không dấu câu ngăn bằng dòng trống chứa dấu cách/tab: đề xuất chia thành hai đoạn; xem trước hiển thị `1/2`, `2/2`, mỗi đoạn 187/280 và nguồn giả, đóng bằng Enter trả tiêu điểm về Xem trước. Đây là một trường hợp UI; CRLF và các dạng còn lại được kiểm tra tại service, không khẳng định mọi dạng Unicode/QA trình duyệt. Server thử đã dừng; không đăng bài.
- Hồi quy 236/236 Python, 67/67 JavaScript. FMT-03, BASE-03 và QA-02 vẫn mở theo phạm vi toàn kế hoạch.

## QA-02 / APR-03: chặn xuất bài cũ khi phiên chưa xác định — 06/11/2026

- Khi UI đã phát hiện kho đổi hoặc chưa xác định kho của phiên mới, luồng bài Facebook cũ nay chặn mở bản xuất, nút sao chép và tải `.txt` trong hộp bản duyệt. Nếu trạng thái đổi trong lúc yêu cầu lấy bản xuất đang chờ, không mở hộp sau phản hồi. Hộp sao chép thủ công không gắn bản xuất bài cũ vẫn cho sao chép để người dùng giữ nội dung; thao tác Ctrl+C trực tiếp không bị ứng dụng kiểm soát.
- Test `legacy approved export cannot cross an unverified session or changed store` thất bại trước sửa; sau sửa kiểm tra hai trạng thái, thay đổi trong lúc chờ, ba nút xuất/copy/tải và hoạt động trở lại khi kết nối hợp lệ; cũng kiểm tra sao chép thủ công không gắn bản xuất. Trên trình duyệt kho giả, sau khi restart server với ID tạm thiếu, khôi phục chưa thành công và nút mở bản duyệt báo bị chặn; sau khi ID khớp xuất hiện, khôi phục và mở bản duyệt thành công. Lượt UI không thử tải hoặc đối chiếu clipboard; server/kho thử đã dọn.
- Hồi quy 235/235 Python, 67/67 JavaScript, `node --check` đạt. Chặn này thuộc giao diện, không ngăn client khác hoặc URL tải trực tiếp; file ID không bảo đảm phát hiện mọi trường hợp thay dữ liệu. QA-02/APR-03 vẫn mở.

## QA-02 / APR-04: không nhận phiên mới khi thiếu định danh kho — 06/11/2026

- Trước sửa, khôi phục phiên có thể nhận token mới chỉ vì đường dẫn giống nhau, kể cả khi một phía không có `store_file_id`. Nay khi token phiên đổi, ứng dụng chỉ nhận token nếu đối chiếu được ID tệp cũ/mới; nếu thiếu thì giữ nguyên nội dung, hiển thị thông báo thường trực và chặn POST cùng thao tác sao chép/tải đầu ra đa kênh. Cập nhật nền không tự bỏ trạng thái chờ; có thể thử **Khôi phục kết nối** lại. Nếu ID hiện lại và khớp, người dùng tự kiểm tra rồi lưu; nếu ID cũ chưa từng có, cần sao chép nội dung thủ công và tải lại trang.
- Test handler tái hiện lỗi trước sửa; sau sửa thử ID đầu cũ có/không, ID mới là `null`, thiếu hoặc rỗng, cả hai đường cập nhật nền/khôi phục. Kiểm tra token cũ không đổi, không gửi POST, chặn sao chép, không tự thoát trạng thái chờ; ID cũ có sẵn và khớp cho phép khôi phục lại. Test bổ sung chặn sao chép và tải nếu trạng thái chuyển sang chưa xác định trong lúc chờ phản hồi.
- Trên trình duyệt kho giả, giữ tiêu đề chưa lưu, khởi động lại server với ID tạm thời `null`, thử khôi phục và lưu: thông báo chưa xác định hiện, lưu bị chặn. Sau khi ID khớp xuất hiện lại, khôi phục thành công và tự lưu tiêu đề; server/kho thử đã dọn. Chỉ thử một biểu mẫu và tình huống tiêm lỗi; không thử nội dung thật.
- Hồi quy 235/235 Python, 66/66 JavaScript, `node --check` đạt. Khi token không đổi, thiếu ID vẫn hoạt động theo đường dẫn; không ngăn request đã gửi, ghi đè cùng tệp hoặc file ID tái sử dụng. QA-02/APR-04 vẫn mở.

## QA-02 / APR-04: giữ định danh tệp khi trạng thái tạm thời thiếu — 06/11/2026

- Trước sửa, phản hồi trạng thái có `store_file_id` rỗng hoặc thiếu thay toàn bộ trạng thái cũ; một lần đọc sau với ID khác tại cùng đường dẫn vì vậy có thể không bị phát hiện. Trang nay giữ ID hợp lệ đầu tiên đã biết trong phiên để so sánh các lần đọc sau, không thay bằng giá trị rỗng hoặc thiếu. Nếu từ đầu chưa có ID thì vẫn không thể chứng minh kho không đổi.
- Test `temporary missing file ID does not erase the last known store identity` thất bại trước sửa và sau sửa kiểm tra `null`, thiếu trường và chuỗi rỗng, tiếp theo là refresh hoặc khôi phục phiên có ID khác; xác nhận giữ nội dung và không gửi POST sau cảnh báo. Trên trình duyệt tích hợp, server kho giả được tiêm phản hồi thiếu ID, sau đó dừng và thay tệp SQLite tại cùng đường dẫn; khôi phục phiên phát hiện kho đổi, giữ tiêu đề và chặn lưu. Server và kho giả đã dọn.
- Hồi quy: 235/235 Python, 65/65 JavaScript; `node --check` đạt. Chưa phát hiện được ghi đè trên cùng tệp, file ID bị tái sử dụng, thay tệp trong khoảng không có ID hoặc request đã gửi; việc tự làm mới lại không thay thế đối soát thủ công. QA-02/APR-04 vẫn mở.

## QA-02 / APR-04: nhận biết tệp kho bị thay — 06/11/2026

- `GET /api/state` trả thêm `store_file_id` là hash thiết bị/file ID khi hệ điều hành cung cấp; giao diện so với trạng thái ban đầu khi cập nhật nền hoặc khôi phục phiên. Nếu cả hai ID có giá trị và khác nhau, trang giữ nội dung và chặn các POST sau đó. Định danh tệp không thay đổi schema hay tệp dữ liệu; khi thiếu ID ở một phía giao diện vẫn chỉ so đường dẫn như trước.
- Kiểm thử Python tạo hai kho SQLite giả, mở lại cùng tệp rồi thay bằng tệp khác tại cùng đường dẫn; đối chiếu ID. Test riêng kiểm tra stat lỗi hoặc file ID bằng 0 trả `null`. Test JavaScript tái hiện trước sửa không phát hiện đổi tệp; sau sửa kiểm tra cả khôi phục phiên và refresh, giữ dữ liệu và không gửi POST; test cũ cũng kiểm tra khôi phục cùng ID.
- Trình duyệt tích hợp với hai kho giả: sửa tiêu đề ở kho A, dừng server, chuyển tệp kho B vào cùng thư mục và khởi động server mới; thử lưu và khôi phục kết nối. UI báo kho đổi, giữ tiêu đề thử và chặn lần lưu tiếp. Chỉ thử thay tệp sau khi dừng server; không thử tắt điện, ghi đè cùng inode hoặc request đang chạy. Đã dừng và dọn server/kho thử.
- Phép kiểm tra là tín hiệu hỗ trợ, không xác nhận toàn vẹn hoặc nguồn gốc dữ liệu. File ID có thể thiếu, tái sử dụng hoặc thay đổi tùy hệ thống tệp; file ID giống nhau không phát hiện nội dung bị ghi đè tại chỗ. Theo [tài liệu Python](https://docs.python.org/3/library/os.html#os.stat_result), `st_ino` khác 0 định danh tệp cùng thiết bị khi được cung cấp; [Microsoft](https://learn.microsoft.com/en-us/windows-hardware/drivers/ddi/ntifs/ns-ntifs-file_id_all_extd_dir_information) nêu ID không bảo đảm duy nhất theo thời gian. QA-02/APR-04 vẫn mở.
- Trước sửa hồi quy gần nhất 233/233 Python, 63/63 JavaScript; sau sửa 235/235 Python, 64/64 JavaScript, `node --check` và `git diff --check` đạt.

## BASE-03 / PUB-02: cảnh báo URL Facebook khác chữ hoa/thường — 06/11/2026

- [Meta Embeds](https://github.com/facebook/meta-embeds-for-wordpress) minh họa URL Facebook với mã bài gồm chữ hoa/thường; tài liệu nhúng này không xác nhận hai cách viết là cùng hoặc khác bài. [RFC 3986 mục 6.2.2.1](https://www.rfc-editor.org/rfc/rfc3986#section-6.2.2.1) phân biệt quy tắc chung của host và các thành phần khác, nhưng không chứng minh riêng cách Facebook xử lý từng URL.
- Bộ đối chiếu Facebook hiện vẫn so đường dẫn không phân biệt hoa/thường và chặn khi nghi trùng để tránh ghi đúp. Với hai URL chuẩn hóa khác cách viết nhưng cùng khóa so sánh, thông báo nay nói **có thể trùng**, yêu cầu đối soát; URL giống hệt sau chuẩn hóa vẫn dùng thông báo trùng. Áp dụng cả xung đột với bản ghi đa kênh, bài cũ và đính chính chính bản ghi. Không đổi quy tắc nhận dạng hoặc dữ liệu đã lưu; có thể vẫn chặn hai URL thực sự khác nhau và chưa có thao tác ghi đè trong UI.
- Test `test_facebook_case_only_claim_is_flagged_as_possible_duplicate_without_writes` tái hiện thông báo khẳng định chắc trước sửa; sau sửa kiểm tra cả ba nhánh, đích đối soát, trường hợp giống hệt và dữ liệu không đổi. Trình duyệt tích hợp trên kho giả: thử ghi URL chỉ khác chữ hoa/thường, thấy thông báo có thể trùng, liên kết mở bản cũ và URL đang nhập được giữ. Không đối chiếu hai bài thật hoặc đăng bài; server và tệp thử đã dừng/dọn.
- Hồi quy sau sửa: 233/233 Python, 63/63 JavaScript. BASE-03 và PUB-02 vẫn mở: chưa chứng minh quy tắc hoa/thường của Meta hoặc mọi alias, vẫn cần đối soát thủ công; QA-02 tổng thể vẫn mở.

## DOC-01: rà lối vào và quy trình nhiều kênh — 06/11/2026

- Đối chiếu README và hướng dẫn với nhãn, xử lý preview/chia/lưu/duyệt/xuất/ghi nhận trong `newsroom/static/app.js`, cùng policy trong `social_formats.py`. README có đường bắt đầu riêng cho bản tin nhiều mục và phân biệt luồng một bài cũ; hướng dẫn nêu cách nhận diện mục lược và yêu cầu tự rà nguồn sau chia. Kiến trúc bổ sung phạm vi snapshot của preview và bản duyệt.
- Cập nhật đối chiếu nghiệm thu theo hồi quy và bằng chứng gần nhất. Đây là rà tài liệu tĩnh cho các phần nêu trên, không phải lượt QA mới hoặc chốt trạng thái 0.4; cần rà lại toàn bộ tài liệu sau thay đổi cuối và trước phát hành. Hồi quy gần nhất vẫn là 232/232 Python, 63/63 JavaScript; lượt sửa tài liệu không thay đổi mã chạy.

## APR-04 / PUB-02 / TEXT-06: khóa lịch sử qua HTTP — 06/11/2026

- Test `test_locked_partial_publications_survive_parent_and_policy_change_over_http` chuẩn bị bằng service một bản tin và hai snapshot hai đoạn X/Threads trên SQLite giả; qua HTTP ghi nhận đoạn đầu của mỗi phiên bản. Sau đó sửa bản tin gốc và giả lập policy mới ở server.
- Với mỗi kênh, HTTP chặn export theo policy cũ nhưng trả snapshot lưu trữ không đổi; retry khóa đoạn đầu trả bản ghi hiện có; ghi nhận URL giả của đoạn còn lại gắn đúng approval cũ. Sau khi hủy đoạn hai, trạng thái trở về 1/2, `locked_at` giữ nguyên, lưu nội dung bị chặn. Retry khóa đoạn đã hủy trả bản ghi cũ không còn hiệu lực, không thay trạng thái; lịch sử giữ sự kiện ghi nhận và hủy.
- Đây là hai fixture qua HTTP với policy được giả lập, không kiểm tra nền tảng thật, mọi lịch trình đồng thời hoặc giao diện trong lượt này. Hồi quy: 232/232 Python, 63/63 JavaScript; không đăng bài hoặc dùng kho vận hành. APR-04, PUB-02, BASE-03 và QA-02 vẫn mở theo phạm vi toàn kế hoạch.

## FMT-03 / TEXT-01 / TEXT-04 / QA-02: chia và xuất theo nguồn — 06/11/2026

- Test HTTP `test_split_save_approve_and_export_preserve_per_item_sources_over_http` dùng hai mục, mỗi mục có một nguồn giả, trên hai phiên bản X và Threads. Mỗi bản có hai đoạn quá giới hạn; đề xuất chia thành bốn đoạn, giữ toàn bộ văn bản trong các ô biên tập, đúng item ID và source ID tương ứng. Đề xuất không tự lưu. Sau khi lưu và duyệt xác nhận giả, đối chiếu chính xác từng đoạn từ đề xuất, preview, export, snapshot và tệp UTF-8, gồm số thứ tự và URL nguồn.
- Trên trình duyệt tích hợp, kho giả riêng cho X: mở hai đoạn, chọn đề xuất chia, xem trước bốn đoạn `1/4`–`4/4`, mỗi đoạn 188/280 và nguồn khớp mục; lưu rồi tải lại trang, mở lại phiên bản thấy bốn đoạn và các lựa chọn mục/nguồn được giữ. Dữ liệu ban đầu chuẩn bị bằng service; không thử duyệt qua UI trong lượt này.
- Hồi quy sau bổ sung: 231/231 Python, 63/63 JavaScript. Đây là hai fixture cụ thể qua HTTP và một luồng UI X; người biên tập vẫn cần xem lại mối liên quan của nguồn ở từng đoạn. Không chứng minh mọi văn bản Unicode, policy nền tảng hoặc QA đa trình duyệt. FMT-03/04, BASE-03 và QA-02 tiếp tục mở; không đăng bài hoặc sử dụng kho vận hành.

## FMT-04 / QA-02: nhận diện mục bị lược khi xem trước — 06/11/2026

- Hộp xem trước hiển thị mã và tiêu đề các mục không có trong phiên bản khi revision bản tin trên trang khớp revision server dùng để dựng. Nếu revision khác hoặc thiếu, chỉ hiển thị mã; vẫn giữ cảnh báo bản tin đã thay đổi khi có bằng chứng revision khác. Mã cũng giúp phân biệt các mục trùng tiêu đề; cảnh báo nằm ngoài nội dung bài.
- Test handler `preview warns if the server sees a newer bulletin revision` thất bại trước sửa vì chỉ hiện mã, sau sửa đạt với hai tiêu đề trùng, mã không tìm thấy và revision cũ; kiểm tra cảnh báo không lẫn vào nội dung xem trước. Hồi quy sau sửa: 230/230 Python, 63/63 JavaScript; `node --check` đạt.
- Trình duyệt tích hợp trên server/SQLite giả: bản tin ba mục, phiên bản X chọn mục đầu và một nguồn; xem trước hiển thị `#2 — Tin thu 1`, `#3 — Tin thu 2`, nội dung chỉ kèm `https://example.com/story-0`. Nhấn Enter trên nút Đóng trả tiêu điểm về Xem trước. Đã dừng server thử; không đăng bài. Đây là một tình huống với một đoạn; chưa xác nhận toàn bộ chia đoạn hay QA đa trình duyệt, FMT-04 và QA-02 vẫn mở.

## DIG-02/03/04 / BASE-02: vòng đời bản tin qua HTTP — 06/11/2026

- Test `test_bulletin_editorial_lifecycle_and_restart_over_http` trên server và SQLite giả: nhập ba tin, tạo bản tin, lưu nội dung/ghi chú/khẳng định, xác nhận rồi thêm và bỏ nguồn; kiểm tra thay nguồn bỏ xác nhận. Cập nhật lại nguồn trong Hộp tin và xác nhận trích đoạn ứng viên đã đổi nhưng snapshot bản tin vẫn nguyên. Đổi thứ tự, thử revision cũ trả 409 không đổi bản tin/lịch sử, thêm và bỏ mục, lưu trữ/khôi phục.
- Test đối chiếu gói tư liệu với bản tin và revision; đối chiếu các sự kiện và snapshot trong lịch sử. Sau đó dừng server, tạo server và `Newsroom` mới trong cùng tiến trình với kho thử, mở phiên mới và xác nhận bản tin, gói, lịch sử giữ nguyên. Lượt UI trước đã thử dừng/mở lại tiến trình riêng và lưu trữ/khôi phục; bằng chứng tương ứng ở các mục dưới đây.
- Kết hợp test cảnh báo nguồn trong `source-warnings.test.js`, test service không kết nối mạng ở đường được thử và lượt người dùng đối chiếu gói ba URL, đánh dấu DIG-02/03/04 và điều kiện biên tập thủ công/gói tư liệu đạt trong phạm vi chức năng trên fixture. Không suy ra mọi đường chạy đều không kết nối mạng; kiểm tra rời trang khi chưa lưu đã được người dùng chọn để sau. G2/QA-02 và policy nền tảng vẫn mở.
- Trước bổ sung: 229/229 Python, 63/63 JavaScript. Sau bổ sung: 230/230 Python, 63/63 JavaScript. Không dùng kho vận hành hoặc đăng bài.

## BASE-02 / FMT-01 / TEXT-01: ba kênh qua HTTP — 06/11/2026

- Test `test_three_channels_are_independent_and_export_exact_preview_over_http` dùng server và SQLite tạm: nhập ba tin qua HTTP, tạo bản tin, lưu nội dung và xác nhận giả cho từng mục. Tạo Facebook trước và xuất được khi chưa có kênh khác; sau đó tạo Threads và X độc lập. Không gọi hoặc đăng lên mạng xã hội.
- Với mỗi kênh, đối chiếu mục/nguồn đã chọn và văn bản cuối với chuỗi kỳ vọng, rồi so preview, export, snapshot duyệt và bytes tệp UTF-8; X có hai đoạn được đánh số và chọn nguồn riêng. Sau khi sửa Facebook, bản đó trở về nháp, không xuất được; trạng thái, revision và export Threads/X giữ nguyên. Các giá trị, URL và xác nhận đều giả lập.
- Đây là một luồng HTTP, không chứng minh mọi Unicode, policy nền tảng, clipboard hoặc UI. Trước bổ sung hồi quy 228/228 Python, 63/63 JavaScript; sau bổ sung 229/229 Python, 63/63 JavaScript. Sau khi tăng assertion đối chiếu chuỗi kỳ vọng, chạy lại riêng test mới đạt. FMT-01 và điều kiện tạo/độc lập ba kênh ở mục 10 được đánh dấu đạt trong phạm vi chức năng này; BASE-03 và QA-02 tổng thể vẫn mở.

## SAFE-01/02 / POST-02 / QA-02: URL có thông tin đăng nhập rỗng — 06/11/2026

- Trước sửa, `safe_url` kiểm tra giá trị tên/mật khẩu bằng tính đúng-sai, nên `https://@example.com/...` và `https://:@example.com/...` được chấp nhận và bị bỏ phần userinfo khi chuẩn hóa. Sau sửa, từ chối mọi userinfo kể cả rỗng; `@` trong đường dẫn hoặc query vẫn hợp lệ. Bộ kiểm tra được dùng chung cho nhập thủ công, nguồn theo dõi, bài legacy và ghi nhận đa kênh; không viết lại các URL hoặc dữ liệu đã lưu.
- Test mới thất bại trước sửa với bốn URL userinfo rỗng, sau sửa đạt. Test service/HTTP kiểm tra từ chối nguồn thủ công, hai URL bài Facebook cũ và hai URL X đa kênh mà không đổi dữ liệu; test nguồn theo dõi xác nhận từ chối trước `read_public` và không lưu nguồn. Phạm vi đã thử là các fixture cụ thể; không kiểm tra mọi URL hoặc toàn bộ transport.
- Trên trình duyệt kho giả, trước sửa giao diện lỗi hiển thị sau hộp nhập. Sau sửa, lỗi nằm trong hộp và giữ URL, tiêu đề, ghi chú; thay URL bằng `https://example.com/news/a@b` và lưu thành công. Test handler DOM giả kiểm tra lỗi thường, kết quả ghi chưa rõ và ghi thành công nhưng tải trạng thái lỗi; nhánh lỗi mạng chưa được thử qua trình duyệt. Server và kho thử đã dọn; QA-02 vẫn mở.
- Trước sửa hồi quy 225/225 Python, 62/62 JavaScript; sau sửa 228/228 Python, 63/63 JavaScript và `node --check newsroom/static/app.js` đạt. Người dùng chọn xem bộ đầu ra giả lập v6 sau; chưa có quyết định triển khai.

## BASE-03 / PUB-02: đối chiếu shortcode Threads mã hóa — 06/11/2026

- Trước sửa, test tái hiện hai chiều `/@user/post/%41bc%5F12` ↔ `/t/Abc_12` và `/t/XyZ_456` ↔ `/@user/post/X%79Z_456`: bản ghi có thể không bị nhận là trùng, kể cả khi đính chính sang cách biểu diễn còn lại. Dữ liệu, URL và xác nhận là giả.
- Khi so trùng, giải mã **một lần** các byte `%XX` thuộc tập URI không dành riêng ASCII, theo [RFC 3986](https://www.rfc-editor.org/rfc/rfc3986); giữ nguyên `%2F`, `%25`, phân biệt hoa/thường, không viết lại URL hoặc lịch sử. Đây là cách so sánh bảo thủ theo chuẩn URI, không phải bằng chứng Meta công nhận URL mã hóa cụ thể hoặc mọi shortcode là duy nhất. Bản ghi trùng đã tồn tại không được tự hợp nhất.
- Test service kiểm tra hai thứ tự, đính chính cùng liên kết, từ chối ghi trùng, giữ URL/sự kiện sau mở lại, phân biệt hoa/thường và không giải mã hai lần; test HTTP kiểm tra 409 có đích đối soát và 400 khi đính chính cùng liên kết. Trên trình duyệt kho giả, thử URL `/t/Abc_12` khi bản trước lưu `%41bc%5F12`: UI chỉ bản ghi cũ và giữ URL đang nhập. Đọc SQLite chỉ đọc sau khi dừng server thấy đúng một ghi nhận và một sự kiện, URL mã hóa được giữ nguyên; kho thử đã dọn.
- Trước sửa: nhóm phiên bản 59/59 đạt, test mới thất bại ở cả hai chiều. Sau sửa: 225/225 Python và 62/62 JavaScript đạt. Chưa thử alias khác, nội dung thật hoặc nền tảng thật; BASE-03 và QA-02 vẫn mở.

## BASE-02 / POST-02/05/06: dữ liệu sai của API nhật ký — 06/11/2026

- Trên server HTTP và SQLite giả, `test_publication_fields_reject_invalid_input_without_partial_writes` thử 128 yêu cầu sai: vị trí, khóa chống lặp, URL, thời gian, revision của ghi nhận; lý do, URL, revision đính chính; cả chín trường số liệu cùng thời gian, khóa và ghi chú. Giá trị sai trả 400, revision sai trả 409; sau từng yêu cầu so lại bản tin, phiên bản, ghi nhận với sự kiện/số liệu, lịch sử và thống kê. Một ghi nhận X giả hợp lệ được tạo để kiểm thử hai route tiếp theo; không truy cập hay đăng lên X.
- Trước bổ sung, bộ server đạt 37/37. Sau bổ sung, toàn bộ Python đạt 223/223 và JavaScript đạt 62/62. Lượt chạy đầu của test mới chưa tạo được bản duyệt vì ghi chú fixture ngắn hơn 20 ký tự; đã sửa dữ liệu fixture, không thay đổi ứng dụng. Test chỉ bao phủ các giá trị và một kênh nêu trên; BASE-02, BASE-03 và QA-02 vẫn mở.

## REL-01: đầu ra ba bản giả lập để xem — 06/11/2026

- Trên SQLite tạm mới, dùng service chuẩn bị ba bản tin nháp có 1/2/3 mục, các khẳng định và dấu kiểm giả lập. Trên trình duyệt tích hợp, mở từng bản tin, chọn và duyệt phiên bản Facebook, Threads, X; UI hiển thị lần lượt 0/1, 0/1, 0/2 ghi nhận cùng nội dung và URL giả. Không có bài đăng thật.
- Sau khi dừng server thử, đọc SQLite ở chế độ chỉ đọc: ba snapshot được duyệt theo `2026-11-05-v6` có hash hợp lệ, tổng số đoạn 1/1/2, không có bản ghi publication. Trích nguyên văn nội dung trong snapshot vào [đầu ra giả lập v6](DAU-RA-PILOT-GIA-LAP-0.4-V6.md); số đếm lấy từ renderer đã lưu trong cùng snapshot. Đã đối chiếu văn bản với phần xuất hiển thị trên trình duyệt. Sau đó dọn kho tạm.
- Đây là các bản nháp **chuẩn bị sẵn bằng service**, không tính là ba pilot đầu-cuối mới hoặc tệp gốc của các pilot đo thời gian trước; các checkbox không có nghĩa đã kiểm chứng nguồn thật. Người dùng chưa xác nhận xem bộ v6 này hoặc quyết định triển khai. BASE-03, QA-02 và REL-01 vẫn mở.

## DOC-01 / REL-01: truy vết ma trận kiểm thử — 06/11/2026

- Tổng hợp từng mã trong mục 8 vào [ma trận bằng chứng](MA-TRAN-BANG-CHUNG-0.4.md), phân biệt test service, HTTP, JavaScript giả, trình duyệt, người dùng và nền tảng thật; mỗi dòng nêu phần chưa kiểm chứng. Script đối chiếu đã kiểm tra đủ 43 ID, các tên test Python được ghi và các liên kết nội bộ trong ma trận đều tồn tại. Đây là kiểm tra tĩnh, không tự chứng minh assertion đủ bao phủ hay thay thế chạy test.
- Đối chiếu nguồn X nêu cách sao chép liên kết bài và ví dụ đường dẫn bài trong Media Studio; các trang đó không đặc tả mọi alias. Trang Facebook qua công cụ công khai yêu cầu đăng nhập. Không sửa validator dựa trên kết quả này; BASE-03, DOC-01 và REL-01 tiếp tục mở.

## DIG-02 / QA-02: tiêu điểm sau khi bỏ nguồn hoặc mục — 06/11/2026

- Sau thao tác xác nhận, giao diện dựng lại các điều khiển nên nút xác nhận không còn. Bổ sung đưa tiêu điểm về tiêu đề có nhãn của mục vừa sửa nguồn hoặc mục liền kề còn lại sau khi bỏ mục. Chỉ khôi phục khi thao tác bắt đầu từ nút xác nhận, vẫn ở đúng bản tin và tiêu điểm chưa được chuyển sang điều khiển khác.
- Test handler DOM giả thất bại trước sửa; sau sửa kiểm tra bỏ nguồn, bỏ mục và không giành tiêu điểm đã được chuyển nơi khác. Trên trình duyệt tích hợp với SQLite giả: dùng Enter mở và xác nhận bỏ nguồn của Alpha, tiêu điểm về tiêu đề Alpha; dùng Enter bỏ Alpha, tiêu điểm về tiêu đề Bravo; Tab tiếp vào ô tiêu đề Bravo. Không thử trình đọc màn hình, mất mạng thật hoặc các luồng bàn phím khác; QA-02 vẫn mở. Server và kho giả đã dừng, dọn.
- Hồi quy trước sửa trên `e061672`: 222/222 Python và 61/61 JavaScript. Sau sửa: 222/222 Python, 62/62 JavaScript và `node --check newsroom/static/app.js` đạt.

## NEWS-04 / DIG-02 / QA-02: bỏ nguồn, bỏ mục và cập nhật số lần sử dụng — 06/11/2026

- Trên trình duyệt tích hợp với SQLite giả có hai mục Alpha và Bravo cùng dùng một URL nguồn `example.com`, xác nhận bỏ nguồn riêng của Alpha: Alpha còn nguồn chung, Bravo giữ cả hai nguồn. Sau đó xác nhận bỏ Alpha: Bravo và nguồn chung vẫn còn; không thể bỏ mục cuối. Chỉ thao tác dữ liệu giả, không mở URL nguồn hay dùng kho vận hành.
- Phát hiện sau khi bỏ mục, danh sách thêm tin vẫn hiển thị số lần sử dụng cũ. Luồng thêm vốn tải lại trạng thái trước khi hỏi xác nhận; lỗi quan sát được là nhãn hiển thị. Sửa cập nhật tạm số lần sử dụng sau ghi thành công và tải lại trạng thái; nếu tải lại lỗi, vẫn giữ kết quả đã bỏ và báo số liệu chưa tải lại. Số tạm có thể không phản ánh thay đổi đồng thời ở nơi khác; luồng thêm vẫn kiểm tra lại trạng thái trước khi tiếp tục.
- Test handler mới thất bại trước sửa vì nhãn còn báo một bản tin, sau sửa kiểm tra số liệu sau tải lại và nhánh tải lỗi khi tin vẫn được dùng ở bản tin khác. Trên kho giả mới, xác nhận bỏ Alpha qua giao diện: danh sách chỉ còn Bravo, nguồn chung vẫn còn và ô thêm tin hiện `Tin giả Alpha` không kèm nhãn cũ. Đây không phải kiểm thử mọi thao tác đồng thời hoặc mọi trình duyệt; QA-02 vẫn mở.
- Hồi quy JavaScript trước sửa 60/60; sau sửa 61/61 JavaScript, 222/222 Python và `node --check newsroom/static/app.js` đạt.

## NEWS-05 / DIG-01 / QA-02: ngày tương lai và giới hạn lựa chọn — 06/11/2026

- `rank_article` trước sửa cộng 30 điểm và ghi “trong 48 giờ” cho thời điểm tương lai tới 2 giờ 24 phút. Test tái hiện với ba mốc tương lai, gồm lệch 1 micro giây; sau sửa mọi thời điểm tương lai được cảnh báo và không nhận điểm độ mới. Test giữ các mốc bằng hiện tại, đúng 48 giờ, ngay sau 48 giờ và đúng 7 ngày; test service kiểm tra dữ liệu trả về từ kho giả.
- Trên trình duyệt tích hợp với 11 tin giả, bộ lọc 7 ngày hiển thị 10 tin và ẩn tin tương lai. Chọn đủ 10, chuyển bộ lọc sang Tất cả: tin tương lai hiện cảnh báo, điểm 20/95 và lý do cần kiểm tra; chọn tin thứ 11 bị từ chối, số chọn giữ 10/10. Chuyển nhóm AI hiện 5 tin đã chọn đang ẩn; tìm `AI 01` hiện 9 tin đã chọn đang ẩn; bỏ tất cả đưa về 0/10 và 0 tin ẩn. Lượt trước đã tạo bản tin từ ba lựa chọn, kể cả các tin ẩn; xem bằng chứng DIG-01/02 bên dưới.
- Trước sửa: hồi quy `be71447` đạt 220/220 Python, 60/60 JavaScript; test mới thất bại cho ba mốc tương lai. Sau sửa: 222/222 Python, 60/60 JavaScript. Server và SQLite fixture đã dừng và dọn. Đánh dấu DIG-01 hoàn tất trong phạm vi chức năng đã nêu; QA-02 tổng thể và các điều kiện G2 khác vẫn mở.

## PUB-02 / POST-03 / QA-02: thử lại lượt ghi nhận đã bị hủy — 06/11/2026

- Server có thể trả lại một lượt cũ `active: 0` khi client thử lại cùng khóa sau khi lượt đó bị hủy. Trước sửa, handler giao diện bỏ qua `active` và thông báo ghi nhận thành công; phản hồi thiếu `active` cũng bị coi là thành công và làm mất khóa thử lại. Sau sửa, lượt không còn hiệu lực hiện cảnh báo kiểm tra lịch sử; phản hồi thiếu trạng thái được coi là kết quả chưa rõ, giữ nội dung và khóa để đối soát. Test service xác nhận retry sau hủy trả đúng lượt cũ `active: 0` và không tăng thống kê.
- Trên trình duyệt tích hợp với kho fixture, server cố ý ngắt phản hồi sau commit URL X giả. Thẻ một báo chưa rõ; thẻ hai thấy 1/1 rồi hủy ghi nhận với lý do giả. Thử lại tại thẻ một bằng khóa cũ: hiện cảnh báo lượt cũ không còn hiệu lực, tiến độ 0/1 và lịch sử giữ URL cùng lý do hủy. Không có bài đăng thật; server và kho thử đã dọn.
- Trước sửa, hồi quy tại `4c93a4d` đạt 220/220 Python và 59/59 JavaScript; test handler mới thất bại ở trường hợp phản hồi thiếu trạng thái. Sau sửa: 220/220 Python, 60/60 JavaScript và `node --check newsroom/static/app.js` đạt. Đây là một tình huống lỗi được tiêm, không chứng minh mọi race hoặc lỗi mạng; QA-02 và PUB-02 vẫn mở.

## SAFE-01: kiểm tra phiên cho URL đầy đủ trong HTTP — 06/11/2026

- Trên server và SQLite fixture, trước sửa `GET http://127.0.0.1:<port>/api/state` không có cookie trả **200**: kiểm tra phiên chỉ nhìn tiền tố của request target, trong khi định tuyến phân tích URL và dùng phần đường dẫn. Cùng cách kiểm tra được dùng trước POST. Chỉ thử trên server fixture cục bộ.
- Kiểm tra phiên nay dùng đường dẫn đã phân tích giống bộ định tuyến; target không hợp lệ trả 400. Test HTTP kiểm tra 16 đường dẫn GET với cả hai dạng request target không có phiên, và kiểm tra tạo bản tin không có cookie, thiếu CSRF hoặc sai Origin, cùng yêu cầu hợp lệ. Ma trận 15 route POST đa kênh kiểm tra thiếu/sai cookie, CSRF, Origin và Host ở cả hai dạng, đồng thời xác nhận handler không được gọi khi bị từ chối.
- Hồi quy trước sửa tại `e97dc56`: 219/219 Python và 59/59 JavaScript. Sau sửa: 220/220 Python và 59/59 JavaScript; sau khi mở rộng danh sách GET, test HTTP tương ứng chạy lại đạt. Đây là bằng chứng fixture, không chứng minh mọi biến thể giao thức hay áp dụng cho tiến trình đang chạy từ mã cũ. Không chạy hay sửa kho vận hành.

## QA-02 / FMT-01: tải danh sách phiên bản chậm sau khi lưu — 06/11/2026

- Test handler tái hiện lỗi từ `b5a4ecc`: POST lưu đã thành công nhưng `app.busy` và vùng biên tập vẫn bị khóa khi GET danh sách phiên bản chưa trả. Sửa để kết thúc trạng thái bận sau POST, chờ danh sách ở nhánh riêng trước khi cân nhắc trả tiêu điểm; không giành tiêu điểm đã chuyển sang điều khiển khác. Test kiểm tra hai nhánh và trạng thái khóa trong lúc chờ.
- Trên trình duyệt tích hợp với SQLite fixture và server cố ý trì hoãn GET danh sách 25 giây sau mỗi lần lưu: lưu bản X giả rồi chuyển tiêu điểm sang tiêu đề bản tin trong lúc chờ; sau khi tải xong, tiêu điểm vẫn ở tiêu đề và nội dung bản X đã lưu hiển thị. Ở lượt lưu tiếp theo không đổi tiêu điểm, nút lưu nhận lại tiêu điểm sau khi tải xong. Server và dữ liệu giả đã dọn.
- Trước sửa, hồi quy `b5a4ecc` đạt 219/219 Python và 58/58 JavaScript; test mới thất bại tại trạng thái bận. Sau sửa, 219/219 Python, 59/59 JavaScript và `node --check newsroom/static/app.js` đạt. Đây là một tình huống trì hoãn được tạo giả, chưa bao phủ mọi lỗi mạng hoặc các hành động khác; QA-02 vẫn mở.

## QA-02 / FMT-01: tiêu điểm sau lưu phiên bản — 05/11/2026

- Trên trình duyệt tích hợp với SQLite fixture riêng, dùng Enter chuyển mục Charlie từ vị trí 3 lên 2 rồi 1; tiêu điểm theo nút lên, sau đó chuyển sang nút xuống tại đầu danh sách. Chọn Facebook bằng bàn phím, nhập nội dung giả, xác nhận bản tin mới và lưu bằng Enter. Trước sửa, tiêu điểm rơi về trang sau khi vùng biên tập dựng lại.
- Sửa để sau lưu thành công và dựng lại, tiêu điểm về nút lưu nếu thao tác bắt đầu tại nút đó, bản tin/kênh vẫn đang mở và tiêu điểm hiện ở trang; không kéo tiêu điểm khỏi điều khiển khác được chọn trong lúc chờ. Test handler tái hiện lỗi trước sửa và kiểm tra cả hai nhánh sau sửa. Trên cùng kho giả, tải lại trang khi không có nội dung chưa lưu, sửa và lưu Facebook bằng Enter: tiêu điểm về nút lưu; Tab tiếp đến “Xem trước”.
- Hồi quy trước sửa trên commit `7ba17cb`: 219/219 Python, 57/57 JavaScript. Sau sửa: 219/219 Python, 58/58 JavaScript; `node --check newsroom/static/app.js` đạt. Server fixture dùng backend từ `7ba17cb`, JS được tải lại sau sửa, đã dừng và xóa dữ liệu thử. Chỉ thử một kênh và một luồng bàn phím; chưa thử trình đọc màn hình hoặc toàn bộ QA-02. Trường hợp rời trang/tải lại khi có nội dung chưa lưu vẫn để sau theo lựa chọn người dùng.

## BASE-02: hợp đồng phản hồi preview và split — 05/11/2026

- Bổ sung `test_preview_and_split_response_contract_over_http` trên server và SQLite fixture: kiểm tra các trường renderer, ba trường ngữ cảnh chỉ có trên preview trực tiếp, revision bản tin, danh sách mục bị lược và kết quả chia một đoạn Threads ngắn. Đối chiếu bản tin, phiên bản và lịch sử không đổi sau hai yêu cầu. Sửa tài liệu API từ “hai trường” thành tên của ba trường thực tế.
- Trước khi thêm test, bộ `test_server.py` đạt 35/35. Sau bổ sung, `python -B -m unittest discover -s tests -q` đạt 219/219 và lệnh sáu tệp JavaScript trong README đạt 57/57. Dữ liệu và URL đều giả; test chỉ bao phủ một đoạn không cần chia, không xác minh mọi dạng chia, lỗi hay hợp đồng API tổng thể. BASE-02 vẫn mở.

## BASE-03 / TEXT-03: ranh giới Threads trên composer — 05/11/2026

- Trên Threads web qua Edge với tài khoản người dùng, nhập chuỗi thử gồm 493 chữ `a` và emoji gia đình `👨‍👩‍👧‍👦` (7 điểm mã): bộ đếm còn **0**. Thêm một chữ `a`: bộ đếm hiện **-1** màu đỏ và nút “Thêm vào thread” bị vô hiệu hóa; nút “Đăng” hiển thị mờ. Không bấm đăng và đã xóa chuỗi thử khỏi ô soạn.
- Các kết quả này phù hợp ranh giới 500/501 của bộ đếm v6 đã kiểm tra bằng test tự động. Quan sát chỉ áp dụng cho chuỗi, giao diện và tài khoản đã thử; không chứng minh toàn bộ quy tắc Unicode, URL hay hành vi khi gửi bài. BASE-03 vẫn mở và bộ đếm trong ứng dụng vẫn là ước lượng.

## BASE-03 / QA-02: xem trước Threads policy v6 — 05/11/2026

- Trên trình duyệt tích hợp, server mã `71ee06a` và SQLite fixture ba mục: tạo bản nháp Threads, nhập emoji `👨‍👩‍👧‍👦` và xem trước. Hộp hiển thị policy `2026-11-05-v6`, cảnh báo ước lượng và 99/500 cho emoji, nhãn nguồn cùng ba URL. Đếm chuỗi đầy đủ bằng Python được 99 điểm mã.
- Đây là một preview chưa lưu hoặc duyệt, không kiểm tra các ranh giới hay bản duyệt v5 trên giao diện; BASE-03 và QA-02 vẫn mở. Không dùng kho vận hành; server fixture đã dừng.

## BASE-03 / TEXT-03: ước lượng Threads v6 — 05/11/2026

- Kiểm tra thêm trên composer Threads qua Edge với 480 ký tự ASCII làm nền: 😷 tính 1; 👍🏽, 🇻🇳, ❤️ và cặp `𠀀🫨` mỗi mẫu tính 2. Những mẫu này cùng emoji gia đình và hai dạng chữ đã thử phù hợp cách đếm điểm mã Unicode. Không đăng bài; đã xóa nội dung thử khỏi ô soạn.
- Trước sửa, toàn bộ hồi quy đạt 216/216 Python, 57/57 JavaScript. Test mới tái hiện năm mẫu emoji bị đếm cao hơn quan sát. Thay thuật toán ước lượng Threads bằng số điểm mã, tăng policy chung lên `2026-11-05-v6`; cập nhật kỳ vọng cũ cho `a😷` từ 5 thành 2. Test mới kiểm tra các mẫu và ranh giới tính toán 500/501; test riêng kiểm tra bản duyệt v5 của cả ba kênh cần xem lại và archive giữ nguyên.
- Sau sửa: Python 218/218, JavaScript 57/57. Đây là kết quả tự động trên fixture; tại thời điểm đó chưa smoke giao diện ứng dụng với policy v6 hoặc kiểm chứng mọi chuỗi, ranh giới 500/501 trên composer thật. Các lượt thử sau được ghi ở hai mục phía trên. Ước lượng có thể sai cả hai chiều và không là bảo đảm đăng được. BASE-03 và QA-02 vẫn mở.

## BASE-03 / TEXT-03: đối chiếu composer Threads và X — 05/11/2026

- Người dùng đăng nhập; trên Edge, nhập chuỗi thử vào trình soạn bài của từng nền tảng, không bấm đăng. So sánh số ký tự còn lại trước và sau mẫu, với nền 480 ký tự ASCII cho Threads và 260 cho X. Với URL dùng nền lần lượt 440 và 250 ký tự ASCII cộng một dấu cách.
- `café` dạng NFC: Threads 4, X 4; `cafe` cộng U+0301: Threads 5, X 4; emoji gia đình `👨‍👩‍👧‍👦`: Threads 7, X 2; URL `https://example.com/very-long-article-url-123456789`: Threads 51, X 23. X có số còn lại tương ứng 16, 16, 18 và 6; Threads tương ứng 16, 15, 13 và 8.
- Đối chiếu hàm cục bộ: bốn kết quả X đều khớp; Threads khớp hai dạng chữ và URL nhưng ước lượng emoji là 25 thay vì 7. Kết quả này chỉ là quan sát bốn mẫu trên giao diện và tài khoản tại thời điểm thử, không xác định quy tắc tổng quát hay mọi URL, emoji và tổ hợp; BASE-03 vẫn mở. Giữ cảnh báo Threads là ước lượng, có thể đếm thiếu ở các chuỗi khác. Không suy ra bộ đếm đúng chỉ từ bốn mẫu.
- Đã xóa văn bản thử trong hai ô. Threads còn hiển thị thẻ xem trước URL thử trong trình soạn, không có bài được đăng; X trở về ô trống.

## FMT-03 / QA-02: chia nội dung Threads dài — 05/11/2026

- Trên trình duyệt tích hợp và SQLite fixture riêng, tạo bản nháp Threads từ ba mục, nhập 12 câu giả giống nhau và chọn đề xuất chia. Giao diện chia thành ba đoạn, mỗi đoạn giữ bốn câu và ba nguồn được chọn; sau khi lưu, preview hiển thị 1/3, 2/3, 3/3, đủ ba URL trên mỗi đoạn và bộ đếm ước lượng 443/500.
- Đây là một trường hợp câu tiếng Việt và nguồn giả; chưa đối chiếu composer Threads thật, các Unicode hoặc ranh giới khác. Nội dung hiển thị có lưu ý cần loại nguồn không liên quan; việc gán nguồn cần người biên tập đối chiếu. Server fixture đã dừng; QA-02 và BASE-03 vẫn mở.

## FMT-03 / QA-02: đề xuất chia Threads ngắn — 05/11/2026

- Trên trình duyệt tích hợp và SQLite fixture riêng, tạo phiên bản Threads từ bản tin ba mục, nhập và lưu một câu tiếng Việt ngắn, rồi chọn đề xuất chia. Giao diện giữ nguyên câu trong một đoạn, giữ ba mục và URL nguồn đã chọn, và hiển thị hướng dẫn đối chiếu nguồn cùng lưu ý về khoảng trắng.
- Đây là trường hợp không cần tách thành nhiều đoạn; chưa kiểm tra chia đoạn dài, lưu sau đề xuất, bộ đếm thực tế của Threads hoặc toàn bộ QA. Server fixture đã dừng, không dùng dữ liệu vận hành.

## DIG-04 / QA-02: đối chiếu gói tư liệu do người dùng cung cấp — 05/11/2026

- Người dùng gửi nội dung sau yêu cầu sao chép gói từ bản tin ba mục trên SQLite fixture riêng tại cổng 18784. Nội dung có tiêu đề `Bản tin thử nghiệm`, đủ ba mục theo thứ tự và các URL `https://example.com/story-0`, `https://example.com/story-1`, `https://example.com/story-2`.
- Đây là bằng chứng đối chiếu nội dung người dùng cung cấp trong một lượt với dữ liệu giả. Phản hồi không mô tả rõ ứng dụng dùng để dán; chưa chứng minh các nhánh clipboard, trình duyệt hay trạng thái revision khác. QA-02 tiếp tục mở.

## Gói tư liệu và revision bản tin — 05/11/2026

- Smoke trình duyệt tích hợp trên mã `a83766a`, kho SQLite giả: server thử từ chối clipboard bằng `Permissions-Policy`, hộp thủ công hiển thị gói revision 5 và nhắc đối chiếu. Thẻ hai lưu tiêu đề lên revision 6; nút sao chép lại ở hộp thẻ một hiện cảnh báo bản tin thay đổi và vẫn giữ gói revision 5. Chưa đối chiếu clipboard sau nhánh này hoặc kiểm tra mọi trình duyệt; Ctrl+C trực tiếp không được kiểm tra lại. Đã dừng server thử.
- Test handler `retrying packet copy from fallback checks the displayed bulletin revision` mô phỏng clipboard bị từ chối, mở hộp thủ công, đổi revision rồi bấm thử lại: không ghi clipboard và hiện cảnh báo, vẫn giữ gói trong ô; nếu revision khớp, thử lại sao chép được. Trước sửa hộp chưa hướng dẫn kiểm tra lại và nút dùng nguyên văn cũ. Bấm Ctrl+C trực tiếp trong ô không thể kiểm tra lại; chưa smoke trường hợp này trên trình duyệt.
- Hồi quy sau sửa: 213/213 Python, 57/57 JavaScript; `node --check newsroom/static/app.js` đạt. Kiểm thử chạy trên fixture, không sử dụng kho vận hành.
- Smoke trình duyệt tích hợp trên server mã `99af640`, SQLite fixture riêng: mở cùng bản tin hai mục revision 5 ở hai thẻ; lưu tiêu đề giả ở thẻ hai lên revision 6. Nút sao chép ở thẻ một báo bản tin đã thay đổi; nút ở thẻ hai báo sao chép thành công. Chưa đối chiếu nội dung clipboard, chưa thử các thay đổi trong khi request đang chờ trên trình duyệt. Server fixture đã dừng; QA-02 vẫn mở.
- Trước sửa, hồi quy `test_bulletins.py` đạt 21/21 và `correction-ui.test.js` đạt 33/33. Test HTTP mới tái hiện phản hồi gói không có revision; sau sửa phản hồi chứa revision của cùng bản tin trong JSON gói, kể cả sau khi sửa tiêu đề. Hàm service trả văn bản cũ vẫn được giữ cho các client nội bộ.
- Test handler kiểm tra bản tin cũ, thay đổi chưa lưu, chuyển bản tin và đổi kho trong lúc chờ đều không sao chép; trạng thái khớp sao chép đúng gói. Thử dùng DOM giả và HTTP trên SQLite tạm, chưa smoke hai thẻ trong trình duyệt. Revision chỉ đối chiếu tại thời điểm phản hồi; thay đổi xảy ra sau đó không được ngăn.
- Sau sửa, Python unittest discover đạt 213/213; sáu tệp JavaScript đạt 56/56, `node --check newsroom/static/app.js` đạt. Một lượt Python trung gian phát hiện fixture tối giản thiếu revision; đã giữ nguyên hợp đồng hàm trả văn bản cũ và chạy lại bộ đầy đủ đạt.

## Đính chính và số liệu trên ba nền tảng — 05/11/2026

- Test `test_three_platform_correction_preserves_each_publication_metrics_and_lock` tạo riêng một biến thể đã duyệt cho Facebook, Threads và X trên SQLite tạm; ghi URL giả, lưu số lượt xem bằng 0 rồi đính chính sang URL giả khác. Với từng nền tảng, test đối chiếu trạng thái hai lượt, lịch sử sự kiện, số liệu vẫn thuộc lượt cũ, lượt mới chưa có số liệu, khóa nội dung và snapshot xuất lưu trữ sau khi mở lại kho.
- Chạy `python -B -m unittest discover -s tests -q`: 212/212 đạt. Chạy sáu tệp JavaScript theo lệnh trong README: 55/55 đạt. Đây là kiểm tra service trên fixture; không xác minh URL thật, giao diện, mọi chỉ số, mọi tổ hợp đính chính hoặc kết quả trên nền tảng. PUB-03/04, BASE-03 và QA-02 tiếp tục mở.

## BASE-02 / VAR-03 / QA-02: xem trước, chia, duyệt và tạo bản sao với bản tin cũ 05/11/2026

- Trước sửa, test tái hiện preview không cảnh báo khi phiên bản đã cập nhật theo bản tin mới ở nơi khác nhưng trang vẫn hiển thị bản tin cũ; test handler cũng cho thấy yêu cầu chia/duyệt/tạo bản sao chưa gửi revision bản tin đang xem.
- Preview trả thêm revision bản tin thực sự được dùng để dựng; UI cảnh báo nếu khác revision đang hiển thị, kể cả khi `needs_update` là false. UI gửi revision đang hiển thị khi chia, duyệt hoặc tạo bản sao; server trả 409 nếu revision được gửi sai hoặc cũ. Trường vẫn tùy chọn với client cũ, nên client không gửi phải tự đối chiếu.
- Test service, HTTP và handler kiểm tra từ chối không ghi dữ liệu/lịch sử, hoạt động với revision hiện tại và cảnh báo preview. Hồi quy Python 211/211, JavaScript 55/55. Trình duyệt tích hợp mở bản tin trên SQLite giả; một tiến trình service khác sửa bản tin và cập nhật phiên bản, sau đó trang cũ chọn phiên bản, xem cảnh báo preview và bị chặn chia đoạn. Chưa thử qua UI các tổ hợp duyệt/tạo bản sao, mọi nền tảng hay toàn bộ QA-02.

## BASE-02 / VAR-03 / QA-02: kiểm tra bản tin đang hiển thị khi lưu phiên bản 05/11/2026

- Trước sửa, test service tái hiện trường hợp bản tin gốc đã đổi, client lấy revision phiên bản mới nhưng vẫn gửi xác nhận dựa trên bản tin đang hiển thị cũ: server chấp nhận lưu. Test handler tái hiện yêu cầu giao diện chưa gửi revision bản tin đang hiển thị.
- Server nay kiểm tra `expected_bulletin_revision` nếu client gửi; sai kiểu hoặc khác revision thực tế trả 409 trước khi ghi. UI gửi revision bản tin đang hiển thị và giữ phần đang soạn khi gặp lỗi. Client cũ bỏ trường vẫn theo hợp đồng cũ và không được bảo vệ bởi kiểm tra bổ sung; không coi đây là bảo vệ cho client ngoài UI mới.
- Test service và HTTP kiểm tra từ chối revision cũ, không thay phiên bản/lịch sử, lưu thành công với revision đúng và client cũ vẫn hoạt động; test handler kiểm tra payload và giữ nội dung khi lỗi. Hồi quy sau sửa: Python 209/209, JavaScript 54/54. Trình duyệt tích hợp trên SQLite giả: thẻ một mở bản tin, thẻ hai sửa và lưu tiêu đề; thẻ một chọn phiên bản sau thay đổi, nhập nội dung và xác nhận đã kiểm tra nhưng bị chặn khi lưu, nội dung còn trên trang. Thẻ hai có bản tin mới lưu phiên bản thành công. Chỉ thử một trường hợp X và thay đổi tiêu đề; chưa chứng minh mọi tổ hợp hoặc toàn bộ QA-02.

## FMT-04 / QA-02: xác nhận trước khi bỏ đoạn 05/11/2026

- Trước sửa, test handler mới tái hiện **Bỏ đoạn** xóa ngay ô đang sửa. Sau sửa, nút mở vùng xác nhận chỉ rõ số đoạn; hủy giữ nội dung và trả tiêu điểm về nút. Nếu nội dung, lựa chọn mục/nguồn hoặc vị trí thay đổi sau khi mở, thao tác bị từ chối và phải xác nhận lại. Sau xác nhận, đoạn chỉ được bỏ khỏi phiên bản đã lưu khi người dùng lưu phiên bản.
- Test handler kiểm tra hủy, thay nội dung, thay nguồn, xác nhận và giữ đoạn còn lại. Trước sửa test mới thất bại; sau sửa toàn bộ Python 207/207 và JavaScript 53/53 đạt. Trên trình duyệt tích hợp với SQLite giả và một phiên bản X hai đoạn, sửa đoạn thứ nhất, mở xác nhận và chọn hủy: nội dung vẫn còn, tiêu điểm về nút. Chưa thử xác nhận bỏ qua giao diện; không suy rộng sang mọi trình duyệt hoặc QA-02 tổng thể.

## QA-01: hồi quy toàn bộ bộ kiểm thử hiện có 05/11/2026

- Trên mã commit `6df28d1`, `rtk proxy python -B -m unittest discover -s tests -q` đạt **207/207**. Bộ này gồm các kiểm thử migration schema 1/2 mô phỏng và schema 3 fixture, đối chiếu các hàng legacy và bản xuất, cùng các nhánh lỗi backup, migration và restore. Các cơ sở dữ liệu kiểm thử nằm trong thư mục tạm.
- `rtk proxy node --test tests/draft-state.test.js tests/source-warnings.test.js tests/request-size.test.js tests/inbox-utils.test.js tests/correction-ui.test.js tests/legacy-save-ui.test.js` đạt **52/52**, không có test bỏ qua. Đã đối chiếu danh sách này gồm cả sáu tệp `*.test.js` hiện có trong `tests`.
- Lần chạy này không dùng kho vận hành, không đăng lên mạng xã hội và không chứng minh mọi lỗi hệ thống hoặc quy tắc nền tảng. Cần chạy lại sau thay đổi chức năng và trước phát hành; QA-02, BASE-03 và quyết định triển khai vẫn mở. Không có SQLite cũ để thử bản sao vận hành theo xác nhận của người dùng.

## FMT-02 / QA-02: xem trước khi bản tin thay đổi ở thẻ khác 05/11/2026

- Trên server từ commit `e33184e` và SQLite giả riêng, tạo bản tin ba mục và phiên bản Facebook nháp. Ở thẻ thứ nhất nhập nội dung phiên bản nhưng chưa lưu; ở thẻ thứ hai sửa tiêu đề bản tin và lưu thành revision 3. Cả hai thẻ dùng trình duyệt tích hợp trên cùng máy; không thao tác kho vận hành.
- Quay lại thẻ thứ nhất, **Xem trước** hiển thị nội dung đang nhập và cảnh báo bản tin gốc đã thay đổi, hướng dẫn sao chép nội dung trước khi mở lại. Đóng xem trước thấy nội dung vẫn còn trong ô. **Lưu phiên bản** báo phiên bản đã thay đổi ở cửa sổ khác và giữ nội dung trên trang. Đọc SQLite ở chế độ chỉ đọc: bản tin ở revision 3, phiên bản ở revision 2 vẫn có nội dung đã lưu là chuỗi rỗng, ba mục vẫn còn.
- Chỉ kiểm tra một thay đổi tiêu đề và một phiên bản Facebook nháp; chưa kiểm tra mọi loại thay đổi, nền tảng hoặc cách khôi phục nội dung sau khi rời trang. Kiểm tra cảnh báo rời trang và tải lại khi có nội dung chưa lưu vẫn để sau theo lựa chọn người dùng. QA-02 tiếp tục mở.

## APR-03 / QA-02: thử lại sao chép từ hộp thủ công 05/11/2026

- Khi clipboard bị từ chối, hộp sao chép thủ công trước đây cho phép nút **Sao chép nội dung** thử lại trực tiếp văn bản cũ mà không kiểm tra bản duyệt. Test handler mới tái hiện lỗi trước sửa. Sau sửa, nút thử lại kiểm tra trạng thái chưa lưu, kho đã báo thay đổi, export hợp lệ và ID/nội dung đoạn; lỗi được hiển thị trong hộp và giữ văn bản. Hộp văn bản khác không giữ nhầm hành động kiểm tra của bản duyệt.
- Hồi quy trước sửa: 207/207 Python, 51/51 JavaScript; sau sửa: 207/207 Python, 52/52 JavaScript. Trên trình duyệt tích hợp dùng SQLite giả và server thử chặn clipboard bằng `Permissions-Policy`, mở hộp thủ công từ một đoạn X, rồi sửa bản tin qua service riêng làm hủy duyệt: nút trong hộp hiển thị lỗi ngay trong hộp, giữ đoạn giả. Đây là một nhánh UI; việc cấp lại quyền và duyệt lại được mô phỏng trong test handler, chưa thử hết các trình duyệt hoặc thay đổi sau phản hồi export.
- Người dùng vẫn có thể dùng Ctrl+C trực tiếp trong ô thủ công; ứng dụng không kiểm tra lại tại thời điểm tổ hợp phím đó. Hộp nhắc đóng và kiểm tra lại nếu có thay đổi ở cửa sổ khác; cần đối chiếu trước khi đăng.

## APR-03 / TEXT-01: đối chiếu trước khi tải tệp 05/11/2026

- Trước sửa, liên kết tải trực tiếp có thể xuất bản duyệt khác với nội dung đang hiển thị hoặc bỏ qua cảnh báo thay đổi chưa lưu. Test handler mới thất bại trước sửa; sau sửa, nút tải chặn nội dung chưa lưu và kho đã báo thay đổi, lấy export hợp lệ rồi đối chiếu ID duyệt, số đoạn và từng đoạn trước khi tạo tệp UTF-8. Test DOM giả bao gồm từ chối export, thay ID, sửa/thêm đoạn và đối chiếu nội dung tệp giả.
- Kiểm thử nền trước sửa: 207/207 Python, 50/50 JavaScript. Sau sửa: 207/207 Python, 51/51 JavaScript. Chưa kiểm tra thao tác tải tệp thực tế trên trình duyệt cho mã mới; việc thay đổi bản duyệt sau phản hồi export vẫn có thể xảy ra. API tải trực tiếp vẫn trả bản duyệt hợp lệ hiện tại và không biết trạng thái giao diện; bảo vệ đối chiếu thuộc nút trên giao diện. Không phát hiện được kho bị thay thế cùng đường dẫn.
- Bổ sung smoke 05/11: server mới từ commit `6f43c21` với SQLite tạm, hai mục và hai đoạn X giả đã duyệt. Trên trình duyệt tích hợp, sửa tiêu đề chưa lưu rồi chọn tải: hiện thông báo yêu cầu lưu. Khôi phục tiêu đề ban đầu, chọn tải: có tệp `.txt`; đọc UTF-8 thấy hai đoạn, đánh số, dấu phân cách và hai URL giả đúng như nội dung hiển thị. Ở thẻ thứ hai, lưu tiêu đề bản tin giả mới làm phiên bản trở về bản nháp; nút tải ở thẻ đầu báo chỉ xuất được phiên bản đã duyệt.
- Smoke chỉ bao phủ một bản X và nhánh hủy duyệt khi sửa bản tin; chưa thử trường hợp duyệt lại ở thẻ khác, mọi trình duyệt hoặc thay đổi xảy ra sau phản hồi export. Không thao tác trên kho vận hành. Cảnh báo rời trang/tải lại với nội dung chưa lưu vẫn để sau theo lựa chọn của người dùng.
- Smoke bổ sung duyệt lại 05/11 trên trình duyệt tích hợp và kho SQLite giả riêng: thẻ đầu giữ bản X hai đoạn đã duyệt; thẻ thứ hai sửa đoạn 1, lưu, xác nhận lại năm mục và duyệt lại. Thẻ đầu vẫn hiển thị đoạn cũ nhưng nút tải báo bản duyệt đã thay đổi và nút sao chép đoạn 1 cũng từ chối. Thẻ thứ hai tải được tệp UTF-8 chứa đoạn 1 mới, đoạn 2 cũ và hai URL nguồn giả, đúng nội dung hiển thị. Chỉ kiểm tra một lần duyệt lại trên X; chưa loại bỏ thay đổi xảy ra sau phản hồi export hay kiểm chứng mọi trình duyệt.

## DIG-02 / DIG-03 / QA-02: thêm mục, sao chép và nhãn khi thiếu tiêu đề 05/11/2026

- Trên trình duyệt tích hợp và SQLite giả riêng, thêm một tin có bốn nguồn vào bản tin một mục: chọn nguồn 2 và 4, giao diện mục mới hiện đúng hai URL. Sao chép bản nháp cũ có bốn nguồn, chọn nguồn 1 và 3: bản tin mới hiện đúng hai URL, bản sao Facebook ở trạng thái nháp. Đọc SQLite ở chế độ chỉ đọc xác nhận các URL theo từng mục và bản nháp cũ vẫn ở revision 1. Các thao tác này thực hiện trước sửa nhãn, không truy cập URL nguồn hoặc tài khoản mạng xã hội.
- Phát hiện bản nháp cũ chưa đặt tiêu đề khiến hộp chọn hiện tên rỗng; mục tạo từ bản nháp đó cũng có nhãn bỏ nguồn và mục rỗng. Bổ sung nhãn thay thế có ID khi thiếu tiêu đề trong hộp chọn, nhãn thao tác và xác nhận; tiêu đề dữ liệu vẫn giữ nguyên. Với tiêu đề hiện có, giữ cách hiển thị trước đó.
- Kiểm thử handler được mở rộng đã thất bại ở hai chỗ trước sửa và đạt sau sửa. Hồi quy trước sửa: 207/207 Python, 50/50 JavaScript; sau sửa: 207/207 Python, 50/50 JavaScript. Trên trình duyệt tích hợp sau sửa, hộp chọn hiện `Bài #1 (chưa đặt tiêu đề)`; bản tin sao chép hiện nhãn nguồn/mục `#3 (chưa đặt tiêu đề)`, mở cảnh báo bỏ nguồn hiện đúng URL và ID rồi hủy. Chưa xác nhận xóa qua UI hoặc thử trình đọc màn hình; QA-02 vẫn mở, phần rời trang/tải lại có nội dung chưa lưu vẫn để sau.

## BASE-03 / TEXT-03: URL Unicode và ví dụ X 05/11/2026

- Đối chiếu lại [tài liệu đếm ký tự X](https://docs.x.com/fundamentals/counting-characters): ví dụ bốn dạng emoji, hai dạng NFC/NFD và hai URL cho kết quả tương ứng tại bộ đếm cục bộ. Bổ sung test tính độc lập trọng số của 15 ví dụ URL không thuần ASCII còn lại trong fixture trích URL đã ghim; tính theo NFC, các dải trọng số v3 và URL kỳ vọng, không gọi bộ tách URL khi tính kết quả kỳ vọng. Không có emoji ngoài URL trong 15 ví dụ này.
- Trước bổ sung 7/7 test conformance đạt; sau bổ sung 9/9, toàn bộ 207/207 Python và 50/50 JavaScript đạt. Phạm vi này không chứng minh mọi URL, emoji sau Unicode 15.1 hoặc composer X thực tế. BASE-03 vẫn mở.
- [Bộ sưu tập Threads API chính thức của Meta](https://www.postman.com/meta/threads/collection/dht3nzz/threads-api?action=share&creator=34203612) đọc được, nhưng phần đã xem không quy định phép đếm Unicode/emoji; trang tài liệu kỹ thuật trực tiếp vẫn không truy cập được trong lượt này. Không thay policy Threads hoặc coi bộ đếm ước lượng là đã xác minh.

## DIG-02 / QA-02: xác nhận bỏ nguồn và mục 05/11/2026

- Thay hộp xác nhận trình duyệt bằng vùng xác nhận có tên mục và URL nguồn. Khi mở và khi xác nhận đều kiểm tra nội dung chưa lưu; khi xác nhận đối chiếu lại ngữ cảnh và revision. Nếu kết quả ghi chưa rõ, thông báo kiểm tra ở thẻ khác; nếu ghi thành công nhưng danh sách tải lỗi thì báo riêng. Máy chủ vẫn kiểm tra revision và giới hạn số mục/nguồn.
- Test handler DOM giả thất bại trước sửa do chưa có xác nhận trong trang. Sau sửa đã thử hủy hai thao tác, chặn nội dung chưa lưu, revision đổi, kết quả ghi chưa rõ, danh sách tải lỗi sau ghi thành công và payload hai thao tác. Hồi quy trước sửa 205/205 Python và 49/49 JavaScript; sau sửa 205/205 Python và 50/50 JavaScript, kiểm tra cú pháp đạt.
- Edge trên SQLite giả: mở và hủy từng xác nhận, quan sát tên mục/URL và tiêu điểm trở về nút tương ứng. Đọc SQLite chỉ đọc sau đó thấy hai mục còn đủ 2 và 1 nguồn, revision bản tin vẫn 1. Chưa xác nhận thao tác xóa qua giao diện trong lượt này; handler được kiểm tra bằng DOM giả và quy tắc backend có test riêng. Chưa thử trình đọc màn hình hoặc toàn bộ QA-02.

## DIG-03 / QA-02: chọn nguồn trong ứng dụng 04/11/2026

- Với tin có hơn ba nguồn, hộp chọn có nhãn cho phép đánh dấu 1–3 nguồn; hủy hoặc Escape dừng thao tác. Áp dụng khi tạo bản tin, thêm mục và sao chép bài cũ. Tin có tối đa ba nguồn giữ cách xử lý cũ; máy chủ vẫn kiểm tra lựa chọn.
- Test mới thất bại trước sửa do gặp `window.prompt`. Sau sửa, test DOM giả kiểm tra giới hạn 0/4, trả đúng nguồn, hủy, chờ lựa chọn ở cả ba luồng và giữ phiên bản bài cũ khi sao chép. Hồi quy trước sửa: 205/205 Python và 47/47 JavaScript; sau sửa: 205/205 Python và 49/49 JavaScript; kiểm tra cú pháp JavaScript đạt.
- Edge và SQLite giả: chọn tin bốn nguồn, xác nhận khi chưa chọn được báo lỗi, hủy giữ tin đã chọn, sau đó chọn các nguồn 1, 3, 4 và tạo bản tin; giao diện mục hiển thị đúng ba liên kết đã chọn. Chưa kiểm tra bằng trình đọc màn hình, hoặc smoke luồng thêm mục và sao chép bài cũ trên trình duyệt. Các tình huống rời trang/tải lại có nội dung chưa lưu vẫn để sau theo yêu cầu.

## DIG-03 / QA-02: biểu mẫu bổ sung nguồn 04/11/2026

- Thay ba `window.prompt` bằng biểu mẫu có nhãn, nút xác nhận và hủy ngay tại mục. Nội dung nguồn đang nhập được tính là chưa lưu; không lưu mục hoặc ghi nguồn khi có các phần khác đang sửa. Khi lỗi, giữ ô nhập; nếu kết quả ghi chưa rõ, yêu cầu đối chiếu bản tin ở thẻ khác. Trường hợp ghi xong nhưng không tải lại danh sách có thông báo riêng.
- Test handler DOM giả thất bại trước sửa vì chưa có biểu mẫu; sau sửa kiểm tra lỗi, kết quả chưa rõ, giữ thay đổi mục khác khi hủy, và phản hồi đúng khi tải danh sách thất bại. Trước sửa hồi quy 205/205 Python và 46/46 JavaScript; sau sửa 205/205 Python và 47/47 JavaScript, `node --check` đạt.
- Edge với kho SQLite giả hai mục: nhập URL sai được báo lỗi và giữ tiêu đề/ghi chú; sửa thành URL `example.com` rồi xác nhận, nguồn xuất hiện ở mục A. Đổi thứ tự A xuống sau B, giao diện và đọc SQLite chỉ đọc đều cho thấy A vẫn có cả hai nguồn, B giữ nguồn riêng; bản tin ở revision 3. Không truy cập URL hoặc dữ liệu vận hành. Chưa thử mất mạng thật, trình đọc màn hình hoặc các tình huống rời trang được người dùng chọn để sau.

## BASE-03 / TEXT-03: đối chiếu nhận diện URL X 04/11/2026

- Lưu ngoại tuyến bốn nhóm gồm 108 ví dụ URL và vị trí từ [twitter-text extract.yml](https://github.com/twitter/twitter-text/blob/30e2430d90cff3b46393ea54caf511441983c260/conformance/extract.yml) tại commit đã ghim; bộ nhận diện dùng trong bộ đếm khớp toàn bộ ví dụ đó. Thêm kiểm tra 76 ví dụ ASCII trong nhóm URL: tính độc lập một đơn vị cho mỗi ký tự và 23 cho mỗi URL đã cho, rồi so với bộ đếm X của ứng dụng. Nguồn, SHA-256 và giấy phép ghi tại `tests/fixtures/TWITTER-TEXT-README.md`.
- Trước bổ sung: 5/5 test conformance đạt. Sau bổ sung: toàn bộ 205/205 Python và 46/46 JavaScript đạt. Các ví dụ kiểm tra mã cục bộ theo tài liệu upstream tại commit ghim, không chứng minh mọi URL, Unicode mới hoặc composer X hiện tại; bộ đếm Threads vẫn là ước lượng và BASE-03 tiếp tục mở.

## FMT-03 / TEXT-05: ranh giới số đoạn 04/11/2026

- Với kho SQLite giả, kiểm thử X và Threads: văn bản gồm 20 câu phải chia thành đúng 20 đoạn; nối các trường biên tập khôi phục chính xác văn bản, mỗi đoạn hợp lệ theo bộ đếm hiện tại, có số thứ tự và URL nguồn. Với 21 câu cùng kích thước, yêu cầu chia bị từ chối; mở lại kho xác nhận revision và các đoạn đã lưu không thay đổi.
- Trước bổ sung: 50/50 test phiên bản; sau bổ sung: 51/51, toàn bộ 203/203 Python và 46/46 JavaScript đạt. Đây là kiểm thử service với dữ liệu giả và policy nội bộ, chưa chứng minh bộ đếm Threads hay composer nền tảng thật; không thay thế QA giao diện.

## DOC-01 / QA-01: lệnh kiểm thử JavaScript 04/11/2026

- Bổ sung `tests/legacy-save-ui.test.js` vào lệnh hiện hành trong README và tài liệu này; trước đó lệnh bỏ sót ba test về lưu bản nháp cũ.
- Chạy đúng lệnh sáu tệp đã cập nhật: **46/46 test đạt**, không có test bị bỏ qua. Đây là kiểm thử tự động, không thay thế QA trên trình duyệt; cần chạy lại toàn bộ bộ kiểm thử trước phát hành.

## APR-04 / APPROVE-05: sửa bản tin gốc đồng thời ghi nhận 04/11/2026

- Trước khi bổ sung, nhóm kiểm thử phiên bản đạt 49/49. Test `test_parent_edit_and_record_serialize_in_both_orders` dùng hai luồng trên cùng kho SQLite tạm, giữ transaction đầu khi luồng thứ hai bắt đầu `BEGIN IMMEDIATE`, rồi lần lượt thử cả hai thứ tự.
- Nếu sửa bản tin gốc lấy khóa trước, ghi nhận dùng revision cũ bị conflict, không có publication, bản chưa khóa trở về nháp và không xuất được. Nếu ghi nhận lấy khóa trước, cả hai thao tác hoàn tất: URL giả gắn với approval ban đầu, phiên bản bị khóa và bản lưu lịch sử vẫn khớp snapshot trước khi sửa bản tin gốc.
- Đây là bằng chứng ở mức service với hai thứ tự được điều phối, không phải kiểm thử đồng thời qua HTTP hoặc mọi loại lỗi hệ thống; không gọi mạng xã hội. APR-04 và QA-02 tiếp tục được theo dõi trong kế hoạch.
- Hồi quy đạt 202/202 Python và 46/46 JavaScript; sau khi bổ sung hai kiểm tra URL và trạng thái vào ca mới, chạy riêng ca đó tiếp tục đạt.

## QA-02 / DIG-02: mở lại sau khởi động máy chủ 04/11/2026

- Trên kho SQLite tạm tạo bằng service, chuẩn bị hai tin và một bản tin giả. Với trình duyệt tích hợp và mã `1a988d9`, chuyển mục thứ hai lên đầu, nhập nội dung tiếng Việt cho mục đó và lưu qua giao diện. Bản tin chuyển từ revision 1 sang 3.
- Dừng tiến trình máy chủ thử, khởi động tiến trình mới với cùng thư mục SQLite và cổng tạm khác, rồi mở lại bản tin qua trình duyệt. Revision vẫn là 3; thứ tự, nội dung đã lưu và hai URL `example.com` theo từng mục hiển thị như trước khi dừng.
- Phạm vi chỉ gồm một bản tin nháp, một lần lưu nội dung và đổi thứ tự; không kiểm tra phiên bản đã duyệt, khôi phục thẻ cũ, dữ liệu chưa lưu hay kho vận hành. Không truy cập URL nguồn hoặc đăng bài; QA-02 vẫn mở.

## QA-02: tiêu điểm khi chọn phiên bản 04/11/2026

- Trên trình duyệt tích hợp với kho SQLite giả, trước sửa chọn phiên bản X bằng phím xuống và Enter làm giao diện dựng lại và tiêu điểm rơi về vùng trang. Baseline JavaScript đạt 45/45; test DOM bổ sung ban đầu không đạt vì danh sách chưa có nhãn truy cập.
- Đã đặt nhãn truy cập cho danh sách phiên bản và danh sách nền tảng mới; sau khi đổi phiên bản, tiêu điểm được khôi phục vào danh sách nếu người dùng chưa chuyển sang điều khiển khác và vẫn ở cùng bản tin. Test DOM kiểm tra trường hợp đã chuyển tiêu điểm hoặc chuyển màn hình không bị giành tiêu điểm.
- Trên trình duyệt tích hợp sau sửa, chọn X bằng phím xuống và Enter giữ tiêu điểm tại danh sách phiên bản; Tab tiếp chuyển tới danh sách nền tảng mới. Thao tác chỉ trên kho giả với một bản tin, một phiên bản X; chưa kiểm tra trình đọc màn hình, mọi cách chọn trên từng trình duyệt hoặc toàn bộ luồng bàn phím. QA-02 vẫn mở; việc thử rời trang/tải lại khi có thay đổi chưa lưu để sau theo lựa chọn của người dùng.
- Hồi quy sau sửa: 201/201 Python và 46/46 JavaScript đạt trên các bộ kiểm thử hiện có và ca mới.

## BASE-02: từ chối request ngắn hơn Content-Length 04/11/2026

- Trước sửa, 31/31 test server hiện có đạt. Test socket mới gửi JSON tạo bản tin hợp lệ nhưng khai báo dài hơn một byte, rồi đóng chiều gửi: server trả 201 và tạo bản tin trên kho giả, dù chưa nhận đủ body.
- Sau sửa, server kiểm tra số byte thực nhận trước khi phân tích JSON hoặc gọi service. Test mới xác nhận trả 400, không tạo bản tin và request đúng độ dài vẫn tạo thành công. Trường hợp client ngắt hoàn toàn hoặc đọc hết thời gian chờ không được kiểm tra riêng; không suy rộng sang mọi lỗi truyền tải.
- Hồi quy sau sửa: `python -B -m unittest discover -s tests -q` đạt 201/201 trên các kho thử. BASE-02 vẫn mở cho những phần hợp đồng chưa đối chiếu.


## FMT-03 / TEXT-04: giữ khoảng trắng trong đề xuất chia 04/11/2026

- Trước sửa, đề xuất chia bỏ khoảng trắng đầu/cuối và dấu xuống dòng tại ranh giới các đoạn. Test mới với X và Threads thất bại khi ghép lại các trường nội dung biên tập. Baseline nhóm phiên bản trước bổ sung: 47/47 Python đạt.
- Đã giữ nguyên toàn bộ chuỗi nguồn trong các trường biên tập của đề xuất; test so sánh ghép chính xác, giữ lựa chọn nguồn, kiểm tra giới hạn và vòng đề xuất → lưu → mở lại. Các test hiện có vẫn kiểm tra nội dung từng đoạn và đánh số 9 → 10, đồng thời bổ sung so sánh ghép nguyên chuỗi. Renderer không đổi: bản xem trước và xuất tiếp tục bỏ khoảng trắng đầu/cuối từng đoạn; thông báo sau chia và hướng dẫn sử dụng nêu rõ để người dùng đối chiếu.
- Trên trình duyệt tích hợp với server mã đang sửa, kho SQLite giả có bản X chứa hai câu và dòng trống tại ranh giới: chọn đề xuất chia, thấy hai ô và thông báo, lưu, xem trước thấy 2 đoạn 208/280 kèm nguồn. Đọc SQLite chỉ đọc sau khi lưu xác nhận ghép hai trường biên tập khớp chuỗi đầu vào. Chưa kiểm tra Threads qua UI, toàn bộ các loại Unicode hoặc tài khoản nền tảng.
- Sau sửa: 200/200 Python và 45/45 JavaScript đạt. Kiểm tra bổ sung ở mức Python với ranh giới LF và CRLF đều đạt; chưa xác minh bảo toàn CRLF qua textarea trình duyệt. QA-02 và BASE-03 vẫn mở.



## APR-01 / FMT-02: giao diện khi đổi policy v4 sang v5 04/11/2026


- Kiểm tra tiếp trên trình duyệt tích hợp với server mã 1b57698 và cùng kho giả: ở phiên bản X chưa ghi nhận, lưu bản duyệt v4 làm bỏ cả năm xác nhận; chọn lại năm ô, lưu và duyệt thành công. Nút tải và sao chép xuất hiện; hộp bản lưu hiển thị policy 2026-11-04-v5.
- Chuẩn bị bằng service một bản X hai đoạn đã duyệt v4, ghi nhận sẵn URL giả cho đoạn đầu; trên UI v5, trạng thái 1/2 và nội dung bị khóa, bản lịch sử và URL đầu vẫn hiển thị, không có nút sao chép/tải để đăng. Nhập và xác nhận URL giả cho đoạn 2: UI chuyển 2/2, hiển thị cả hai URL và vẫn ghi policy lịch sử v4. Chỉ ghi nhận thông tin vào kho giả, không truy cập hay đăng lên X. Chưa thử policy thay đổi cùng lúc bản tin gốc thay đổi hoặc mọi kênh; QA-02 và BASE-03 vẫn mở.


- Trên kho SQLite giả riêng, tạo bằng service ba phiên bản Facebook, Threads và X, mỗi bản một đoạn, đã duyệt theo policy `2026-11-04-v4` và chưa ghi nhận đăng. Chạy server từ mã `a22deb0` với policy v5; trình duyệt tích hợp hiển thị cả ba phiên bản và cảnh báo quy tắc đã đổi, yêu cầu lưu, kiểm tra và xác nhận lại.
- Với từng kênh, chọn **Xem bản lưu lịch sử**: hộp thoại ghi policy v4 và hiển thị nội dung cùng URL nguồn giả. Vùng xuất của cả ba hiển thị bản lịch sử và không có nút sao chép/tải để đăng. Ở phiên bản X, **Xem trước** hiển thị policy v5 và 59/280 cho đoạn mẫu. Đây là smoke với dữ liệu chuẩn bị sẵn; chưa thử duyệt lại theo v5, phiên bản đã ghi nhận một phần, CRLF qua giao diện hoặc composer thật.
- Hồi quy sau sửa: 198/198 Python và 45/45 JavaScript đạt. Test DOM giả bổ sung kiểm tra thông báo ở cả hai trạng thái khóa và không hiển thị nút sao chép/tải khi chỉ có bản lịch sử. Test không thay thế kiểm tra toàn bộ giao diện.
- Khi phiên bản chưa khóa, vùng xuất trước sửa hướng dẫn tạo bản sao, mâu thuẫn với cảnh báo yêu cầu lưu, kiểm tra và duyệt lại phiên bản hiện có. Đã chỉnh thông báo theo trạng thái khóa. Smoke lại trên cùng kho giả: phiên bản X chưa ghi nhận hướng dẫn kiểm tra, lưu và duyệt lại; phiên bản X đã ghi nhận đủ và bị khóa hướng dẫn tạo bản sao nếu cần sửa. Không thử bản đã ghi nhận một phần; không coi smoke này là hoàn tất QA-02 hoặc BASE-03.


## FMT-02: hiển thị phiên bản quy tắc trong xem trước 04/11/2026

- Trên trình duyệt tích hợp với server mã `3e39f7b` và kho minh họa tạm: chuẩn bị bằng service một bản tin hai mục và ba phiên bản nháp chỉ dùng mục đầu. Mở lần lượt Facebook, Threads, X qua giao diện và xem trước: cả ba hiện `2026-11-04-v4`, cảnh báo bộ đếm riêng, thông báo mục 2 không có trong phiên bản, nội dung và URL nguồn giả của mục 1. Đây là smoke ba bản nháp đã chuẩn bị sẵn; không chứng minh chính sách khớp nền tảng thật hay toàn bộ QA.
- Trước sửa, test handler với DOM/API giả thất bại vì hộp xem trước phiên bản chưa khóa không hiển thị `policy_version` do server trả. Sau sửa, hộp hiện phiên bản quy tắc cùng cảnh báo bộ đếm; vẫn hiện cảnh báo khi bản tin gốc đã thay đổi và giữ cảnh báo các mục bị lược. Văn bản bài và nguồn không thay đổi.
- Hồi quy nền trước sửa: Python 195/195 và 40/40 JavaScript ở nhóm thử, không tính test đang mở rộng để tái hiện lỗi. Sau sửa: `python -B -m unittest discover -s tests -q` 195/195 và `node --test` 44/44. Đây là kiểm thử handler với DOM/API giả; chưa kiểm tra hiển thị mới trên trình duyệt và không chứng minh policy trùng với nền tảng thật.

## BASE-02: revision lưu trữ và phạm vi khóa ghi nhận 04/11/2026

- Đối chiếu HTTP trên kho giả: `revision` nội dung sai kiểu ở yêu cầu lưu trữ trả 409 và không lưu trữ; `archived` hoặc `archive_revision` sai kiểu trả 400. Mở rộng test vòng đời ghi nhận: dùng khóa đã ghi cho một phiên bản khác trả 409, không tạo ghi nhận cho phiên bản kia và tổng ghi nhận vẫn là 1. Đây là các trường hợp bổ sung cho test hiện có, không thay đổi logic ứng dụng.
- `python -B -m unittest discover -s tests -p test_server.py -q` đạt 31/31 trước và sau bổ sung. Đã sửa tài liệu API để phân biệt các mã lỗi, phạm vi khóa toàn kho và hai trường trạng thái lưu trữ trong phản hồi. Phần còn lại của BASE-02 vẫn cần đối chiếu; không suy rộng các kết quả này sang mọi trường hợp API.

## FMT-02 / QA-02: cảnh báo xem trước khi bản tin gốc đã đổi 04/11/2026

- Trên trình duyệt tích hợp với server mã `6f9e7dc` và kho minh họa SQLite tạm, mở cùng bản tin ở hai thẻ; thẻ một chọn phiên bản X giả ở revision bản tin 1, thẻ hai sửa tiêu đề và lưu thành revision 2. Thẻ một nhập nội dung đoạn chưa lưu rồi bấm xem trước: hộp xem trước hiện nội dung mới nhập, nguồn giả và cảnh báo sao chép nội dung chưa lưu trước khi mở lại bản tin. Sau khi đóng hộp, nội dung chưa lưu vẫn còn trong ô. Đây là một tình huống UI với dữ liệu giả, không chứng minh mọi tổ hợp đồng thời hoặc toàn bộ QA-02.
- Khi bản tin được sửa ở cửa sổ khác sau lúc mở phiên bản, server trả `needs_update: true` cho preview nhưng hộp xem trước trước đây không hiển thị thông tin đó. Test handler với DOM/API giả tái hiện cảnh báo bị thiếu trước sửa; sau sửa hộp xem trước nhắc sao chép nội dung chưa lưu trước khi mở lại bản tin, rồi kiểm tra trước khi duyệt. Khi `needs_update: false` không hiện cảnh báo này.
- Test service `test_approved_export_matches_preview_and_changes_invalidate` đối chiếu `needs_update` trước và sau khi sửa bản tin, đồng thời xác nhận export cũ bị chặn. Toàn bộ Python 195/195, JavaScript 44/44 đạt. Chưa smoke tình huống hai cửa sổ qua trình duyệt; đây là cảnh báo bổ sung, không thay cho cổng duyệt/export phía server.

## BASE-02: kiểu dữ liệu đầu vào đa kênh 04/11/2026

- Test `test_invalid_multichannel_field_types_do_not_change_saved_data` gửi 34 giá trị sai kiểu qua HTTP tại sáu nhóm trường chọn tin, thứ tự mục, `verified`, `claims` và `segments` của save/preview. Các yêu cầu đều trả 400 JSON; bản tin, phiên bản, lịch sử và số bản tin trên kho giả không đổi. Sau bổ sung, toàn bộ Python 195/195 đạt; JavaScript 43/43 đã đạt ở hồi quy trước, mã JavaScript không đổi trong lượt này.
- Bổ sung mô tả kiểu nguồn, khẳng định, đoạn và preview tại `API-BAN-TIN-DA-KENH.md`, bao gồm khác biệt giữa `source_ids: null` và `source_selection: null`. Phạm vi này không chứng minh mọi trường, tổ hợp dữ liệu hay giao diện; BASE-02 vẫn mở.

## BASE-03 / FMT-02: đếm CRLF trong bài X 04/11/2026

- Bộ parser Python cũ gộp CRLF thành LF trước khi đếm, dù văn bản xuất vẫn giữ CRLF. Theo [mã JavaScript twitter-text được ghim](https://github.com/twitter/twitter-text/blob/30e2430d90cff3b46393ea54caf511441983c260/js/src/parseTweet.js), bộ đếm tham chiếu chuẩn hóa NFC và đếm trên chuỗi đó, không gộp CRLF. Trước sửa, `A\r\nB` bị tính 3 thay vì 4; một bài gồm cả nguồn bị tính 280 thay vì 281 và có thể lọt cổng duyệt.
- Bổ sung test tái hiện trước sửa, sau sửa kiểm tra CRLF/LF/CR, NFC và ranh giới 280/281; test service xác nhận preview tính 281 và từ chối duyệt, bản nháp được giữ. Policy tăng lên `2026-11-04-v5`; test chính sách cũ v4 xác nhận bản chưa đăng cần kiểm tra lại và archive vẫn giữ. Vì policy dùng chung, bản chưa đăng đã duyệt của cả ba kênh cần kiểm tra lại. Hồi quy sau sửa: 198/198 Python và 44/44 JavaScript. Chưa đối chiếu hành vi composer X thực tế hoặc smoke policy v5 trên trình duyệt; BASE-03 và QA-02 vẫn mở.

## APR-04: lưu phiên bản cạnh tranh với ghi nhận URL 04/11/2026

- `test_competing_edit_and_record_keep_approval_and_publication_consistent` thực hiện bốn lần trên SQLite tạm, mỗi lần cho hai luồng lưu nội dung và ghi nhận URL giả bắt đầu với cùng revision. Kiểm tra đúng một thao tác thành công; nếu ghi nhận thắng thì nội dung và snapshot duyệt được giữ, còn nếu lưu thắng thì không có publication và bản sửa không xuất được dưới nhãn đã duyệt. `test_variants.py` đạt 46/46; hồi quy toàn bộ Python 196/196 và JavaScript 44/44 đạt. Kiểm thử chấp nhận cả hai thứ tự nhưng không bảo đảm bộ lập lịch đã chạy cả hai trong một lượt; không thay thế mọi tình huống race hoặc QA qua giao diện.

## SAFE-01 / SAFE-03: bổ sung kiểm tra route lưu trữ và tài nguyên tĩnh 04/11/2026

- Mở rộng danh sách kiểm tra HTTP bảo vệ 15 route POST đa kênh, bao gồm route lưu trữ: thiếu/sai cookie, thiếu/sai CSRF, thiếu/sai Origin và sai Host đều bị từ chối trước khi gọi hàm nghiệp vụ; header hợp lệ được chuyển đến đúng handler giả. Test dùng server và kho tạm, không chứng minh mọi route có thể được bổ sung trong tương lai.
- Kiểm tra cả bảy tài nguyên tĩnh được cho phép: HTTP 200, kiểu nội dung, `nosniff`, CSP và từ chối Host lạ. Năm đường dẫn không cho phép, gồm traversal thô/mã hóa và `index.html` dưới `/static`, trả 404. `python -B -m unittest discover -s tests -p test_server.py -q`: 31/31 đạt. Chưa thay thế QA trình duyệt hoặc kiểm tra mọi biến thể request.

## DIG-02: lưu trữ và khôi phục bản tin 04/11/2026

- Xác nhận lưu trữ/khôi phục chuyển vào trang, nêu tên và thao tác; nút Hủy không gửi yêu cầu, tiêu điểm chuyển đến nút xác nhận và trở về nút ban đầu khi hủy. Handler kiểm tra lại thay đổi chưa lưu và ngữ cảnh trước khi gửi. Test DOM giả tái hiện thiếu xác nhận trước sửa, kiểm tra hủy, dữ liệu chưa lưu, ngữ cảnh đổi, kết quả chưa rõ và lỗi tải danh sách. Trước và sau sửa: Python 195/195, JavaScript 44/44 đạt.
- Smoke trên trình duyệt tích hợp với server mã đang sửa và SQLite giả riêng: hủy lưu trữ, xác nhận lưu trữ, thấy bản tin ẩn khỏi danh sách mặc định, bật hiện bản lưu trữ, mở và xác nhận khôi phục, sau đó tắt bộ lọc vẫn thấy bản tin. Đọc SQLite chỉ đọc thấy đúng một sự kiện `bulletin_archived` và một `bulletin_unarchived`, revision nội dung vẫn 1. Dữ liệu và nguồn là giả; chưa thử trình đọc màn hình, mất mạng thật hoặc toàn bộ QA-02.

- Thử giao diện trên trình duyệt tích hợp với server mã `3212a4f`, kho minh họa SQLite tạm riêng và một bản tin giả: nút **Lưu trữ bản tin** xuất hiện, bấm nút hiện xác nhận có tên bản tin và thông tin có thể khôi phục. Công cụ không lấy được hộp thoại và lần đọc tiếp theo hết thời gian chờ; chưa chọn Đồng ý hoặc kiểm tra khôi phục. Đọc SQLite ở chế độ chỉ đọc sau đó thấy lịch sử chỉ có sự kiện tạo, chưa có sự kiện lưu trữ. Đây chưa phải bằng chứng hoàn tất smoke lưu trữ/khôi phục.
- Người dùng chọn lưu trữ có thể khôi phục. Trên kho fixture, test `test_archiving_bulletin_preserves_approved_and_recorded_versions` kiểm tra một bản duyệt chưa ghi nhận và một phiên bản đã ghi nhận một đoạn, cùng URL và số liệu 0: lưu trữ và khôi phục giữ nội dung, revision, snapshot duyệt, lịch sử publication, số liệu và thống kê; backup/restore giữ trạng thái lưu trữ và dữ liệu. Không có dữ liệu hay bài đăng thật.
- `test_archive_conflicts_with_concurrent_archive_or_content_edit` chạy hai yêu cầu đồng thời: một thành công, một conflict, chỉ một sự kiện; trạng thái không đổi không tạo thêm sự kiện và yêu cầu dùng revision nội dung cũ bị từ chối. Test danh sách kiểm tra trạng thái độc lập của hai bản tin; test HTTP kiểm tra session/CSRF, kiểu dữ liệu, conflict và chu kỳ lưu trữ/khôi phục.
- Test handler giao diện trong DOM giả kiểm tra chặn khi có nội dung hoặc URL chưa lưu, hủy xác nhận, ẩn/hiện danh sách lưu trữ, khôi phục, cảnh báo kết quả chưa rõ, báo đúng khi đã khôi phục nhưng tải lại danh sách thất bại, và không hiện nút khi backend cũ chưa hỗ trợ lưu trữ. Test thiếu chức năng đã thất bại trước triển khai; trường hợp phản hồi ghi thành công nhưng tải danh sách thất bại cũng thất bại trước khi sửa thông báo.
- Trước sửa: Python 190/190, JavaScript 42/42. Sau sửa backend và UI: Python 194/194, JavaScript 43/43; không đổi schema. Chưa thử nút mới trên trình duyệt; QA-02 và DIG-02 vẫn mở cho bước đó. Lưu trữ chỉ thay cách hiển thị danh sách, không khóa chỉnh sửa nếu bản tin được mở lại.

## NEWS-05: ngày nguồn cũ qua nửa đêm Việt Nam 04/11/2026

- Trình duyệt tích hợp trên server mã `8746864` với kho minh họa tạm chứa hai tin giả có thời điểm `2026-10-23T16:59:00+00:00` và `2026-10-23T17:01:00+00:00`. Bộ lọc mặc định 7 ngày không hiện hai tin; chọn **Tất cả** hiện lần lượt ngày `23/10/2026` và `24/10/2026` trên danh sách. Phần chi tiết tương ứng hiện `23:59 23/10/2026` và `00:01 24/10/2026`. Lượt này kiểm tra hai thời điểm cũ, không bao phủ mọi bộ lọc hoặc trạng thái ngày.
- Trước sửa, kiểm thử handler giao diện dùng dữ liệu giả và đồng hồ cố định tái hiện tin từ 8 ngày trở lên hiển thị `23:59` thay vì `23/10/2026`: định dạng tiếng Việt trả giờ trước ngày, trong khi mã lấy phần đầu chuỗi. Sau sửa, định dạng ngày riêng với múi giờ `Asia/Ho_Chi_Minh`; hai thời điểm UTC ở hai phía nửa đêm được hiển thị `23/10/2026` và `24/10/2026`.
- Test cũng kiểm tra tin gần đây qua nửa đêm, ngày tương lai và ngày chưa rõ. Test mới thất bại trước sửa và đạt sau sửa; toàn bộ `node --test` 42/42 và `python -B -m unittest discover -s tests -q` 190/190 đạt. Đây là test JavaScript chạy handler thật trong DOM giả; lần smoke trình duyệt sau đó chỉ bao phủ hai ngày nguồn cũ như ghi ở trên.

## MIG-01/04 và QA-03: nâng cấp, restore và đường lui trên fixture 04/11/2026

- Mở rộng `test_upgrade_reduced_schema_1_and_2_preserves_legacy_exports` và `test_real_v3_fixture_preserves_all_legacy_rows_and_approved_exports`: sau nâng cấp schema 1/2 mô phỏng và schema 3 từ fixture mã cũ, kiểm tra version 4, `integrity_check`, `foreign_key_check`, hai bản xuất và các hàng bài nguồn, nguồn bài, bản nháp, lịch sử và số liệu. Fixture schema 3 còn đối chiếu nguồn tùy chỉnh và thiết lập; schema 1/2 là mô phỏng bằng cách rút gọn fixture 3, không phải snapshot lịch sử.
- `test_restore_rejects_physically_damaged_database_before_creating_destination` làm hỏng trang b-tree của bảng draft trong một backup fixture; restore từ chối, không tạo thư mục đích và không thay đổi backup hỏng. Các test khác kiểm tra đích đã tồn tại, lỗi sao lưu/migration, gián đoạn restore, version tương lai và cấu trúc hoặc khóa ngoại sai.
- Thử đường lui liên phiên bản một lần trên thư mục tạm: tạo kho từ `tests/fixtures/legacy-v3.sql` (fixture được tạo bởi mã `a180354`), chạy mã 0.4 tại `1c3ff2b` để nâng schema 3 → 4, đối chiếu bảy bảng legacy và hai bản xuất, tạo một bài và bản tin giả sau nâng cấp. Dùng restore của 0.4 khôi phục backup `pre-v04` sang thư mục mới, rồi chạy mã 0.3.1 tại `4680ee1` trong tiến trình riêng. Mã cũ mở được schema 3, `integrity_check=ok`, không có lỗi khóa ngoại; bảy bảng và hai bản xuất khớp fixture ban đầu. Công việc giả tạo sau nâng cấp không nằm trong backup cũ và không được tự hợp nhất.
- Baseline migration trước mở rộng: 14/14; sau bổ sung: 15/15. Hồi quy `python -B -m unittest discover -s tests -q`: 190/190; `node --test`: 41/41 (mã JavaScript không đổi khi thêm test Python). Đây là bằng chứng trên dữ liệu giả, không chứng minh mọi dạng schema lịch sử, payload hay lỗi hệ thống tệp. Người dùng xác nhận không có SQLite cũ nên không thử bản sao vận hành và không triển khai ứng dụng.

## DB-01/02: xác nhận hợp đồng schema trước khi sử dụng 04/11/2026

- Trước sửa, ba fixture schema 3 có cột legacy bị thiếu, bảng bản tin tồn tại sai cấu trúc hoặc hàng history mồ côi vẫn được nâng mốc lên 4. Test mới tái hiện cả ba trường hợp. Sau sửa, runner tạo bảng trong transaction, kiểm tra cấu trúc bảng/cột legacy cần thiết, cấu trúc và ràng buộc bảng mới cùng `foreign_key_check` trước khi đặt `user_version`; nếu lỗi thì rollback. Test đối chiếu schema, hàng draft/history và version 3 trước/sau; bản backup trước nâng cấp tồn tại và `integrity_check` trả `ok`.
- Trước sửa, kho đã ở schema 4 thiếu chỉ mục, thiếu cột legacy hoặc có số liệu mồ côi vẫn mở được. Test mới tái hiện ba trường hợp; sau sửa, runner dùng một read transaction để đối chiếu version, cấu trúc và khóa ngoại, dừng khi không hợp lệ. Test xác nhận version, schema, bản tin và số liệu fixture không thay đổi. Kiểm tra có thể tăng thời gian mở theo lượng dữ liệu; không thay `integrity_check` hoặc kiểm tra ngữ nghĩa từng payload.
- Baseline trước sửa: 12/12 test migration. Sau sửa: 14/14 test migration, toàn bộ 189/189 Python và 41/41 JavaScript đạt. Fixture v1/v2 mô phỏng và fixture v3 tổng hợp vẫn nâng cấp, xuất và khôi phục trong bộ test. Người dùng xác nhận không có dữ liệu SQLite cũ nên không chạy migration trên bản sao vận hành; chưa mô phỏng mọi lỗi hệ thống tệp hoặc kiểm chứng toàn bộ dạng schema lịch sử.

## MIG-03: khởi động lại schema 4

- Mở rộng `test_migration_preserves_legacy_and_backups_and_is_idempotent`: sau khi nâng cấp fixture schema 3 và tạo một bản tin mới ở schema 4, chụp các hàng trong tất cả bảng người dùng, mở `Newsroom` thêm hai lần rồi đối chiếu toàn bộ hàng, export legacy, version 4, `integrity_check`, `foreign_key_check` và số backup migration. Bộ migration 12/12 đạt; toàn bộ 183 Python và 37 JavaScript đạt. Đây là dữ liệu giả; không chứng minh mọi tình huống mất điện hay hệ thống tệp.

## QA-02: chuyển bản tin có thay đổi chưa lưu 04/11/2026

- QA-02 / chưa lưu, ngày 04/11/2026: người dùng tự kiểm tra trên Edge với kho SQLite giả gồm `Bản tin thử A` và `Bản tin thử B`, mã server tại `7dc2623`. Sau khi sửa tiêu đề A mà không lưu, chọn B rồi hủy cảnh báo giữ A và giá trị đang nhập; chọn B lần nữa và đồng ý mở B; quay lại A thấy tiêu đề ban đầu. Người dùng xác nhận cả bốn bước đạt. Đọc lại API kho thử thấy A và B đều revision 1, tiêu đề ban đầu, lịch sử chỉ có `created`, xác nhận không có bản lưu ngoài ý muốn. Các lựa chọn trong hộp thoại dựa trên báo cáo của người dùng; không suy rộng sang rời trang, phiên bản hoặc biểu mẫu khác. QA-02 vẫn mở.

## QA-02: phản hồi ghi nhận bị ngắt 04/11/2026

- Smoke 503 sau commit: server fixture ghi số liệu X 456 lượt xem, 0 lượt thích rồi thay phản hồi thành HTTP 503 với nội dung lỗi giả. Trình duyệt giữ giá trị và cảnh báo có thể đã lưu; retry cùng biểu mẫu cho thấy một lượt số liệu với các trường chưa nhập là chưa biết. Log server thử xác nhận thời điểm tiêm sau commit. Chỉ kiểm tra trường hợp số liệu, không chứng minh toàn bộ 5xx hoặc lỗi mạng thật.

- Phản hồi 5xx của POST: test JavaScript mô phỏng 503 trước sửa không gắn cờ kết quả chưa rõ; sau sửa có cờ và thông báo trung tính, GET không mang cờ, 409 vẫn giữ đích xung đột. Các handler ghi nhận/số liệu/đính chính dùng cờ để yêu cầu đối soát. Hồi quy sau sửa đạt 183 Python, 37 JavaScript. Đây là test giả lập response, chưa tiêm 5xx sau commit qua HTTP hay trình duyệt và không chứng minh mọi lỗi hệ thống.

- Smoke trình duyệt tích hợp trên SQLite fixture riêng, server tiêm ngắt socket sau commit: nhập số liệu X 123 lượt xem, 0 lượt thích; cảnh báo hiện và giữ giá trị. Retry cùng nội dung hiển thị một lượt số liệu, với các trường còn lại chưa biết. Sau đó thử đính chính URL giả; cảnh báo hiện và giữ lý do/URL. Phát hiện dòng “đính chính chưa lưu” gây hiểu nhầm khi kết quả chưa rõ: test mới thất bại trước sửa; sau sửa hiển thị “đính chính đang đối soát”, thẻ khác thấy URL mới và một mục lịch sử. Nút bỏ được đổi thành “Bỏ nội dung biểu mẫu”, xác nhận nhãn qua cây giao diện. Hồi quy sau sửa 183 Python, 36 JavaScript đạt. Đây là các trường hợp tiêm lỗi riêng, không chứng minh mọi lỗi mạng hay dữ liệu vận hành.

- PUB-04 / đính chính: mô phỏng lỗi kết quả chưa rõ tại handler giao diện. Trước sửa thông báo số liệu không nói rõ khả năng đã lưu; sau sửa, số liệu và đính chính hiển thị cảnh báo đối soát, giữ đầu vào. Test số liệu kiểm tra retry cùng nội dung dùng cùng khóa, đổi nội dung dùng khóa mới; test đính chính kiểm tra giữ lý do/URL. Đây là test DOM/API giả, chưa smoke cảnh báo trên trình duyệt hoặc thử mọi lỗi mạng. Hồi quy trước và sau sửa đều đạt 183 Python, 36 JavaScript; test cảnh báo mới thất bại trước sửa.

- Bổ sung lỗi đọc phản hồi sau khi `fetch` đã trả header: trước sửa test JSON bị cắt không đánh dấu kết quả ghi chưa rõ; sau sửa, test giả lập JSON bị cắt và luồng văn bản lỗi đều đánh dấu POST, còn GET không mang cờ đó. Trường hợp 401/403 vẫn mở vùng khôi phục phiên nếu có trạng thái ứng dụng. Hồi quy sau sửa: 183/183 Python, 36/36 JavaScript; test mở rộng cho văn bản chạy riêng đạt. Chưa thử kịch bản đọc body lỗi qua trình duyệt hoặc mạng thật.

- Trên server riêng chạy checkout hiện tại và SQLite fixture, đóng socket ngay sau khi ghi URL X giả thành công. Trình duyệt hiển thị cảnh báo cố định rằng kết quả chưa rõ, giữ URL và xác nhận. Tab thứ hai thấy một đoạn đã ghi nhận; thử lại trên tab đầu hiển thị 1/2 và tổng vẫn là một đoạn. Không có bài đăng thực.
- Trước sửa, giao diện chỉ thông báo mất kết nối chung. Sau sửa, lỗi `fetch` khi xác nhận ghi nhận có cảnh báo riêng và giữ khóa thử lại; sửa URL ẩn cảnh báo. Test handler mô phỏng kiểm tra cảnh báo, URL và khóa. Hồi quy trước sửa: 183 Python và 34 JavaScript đạt; sau sửa: 183 Python và 35 JavaScript đạt.
- Phạm vi là một lần tiêm lỗi sau commit cho ghi nhận đa kênh; chưa chứng minh mọi lỗi mạng, lỗi đọc nội dung phản hồi sau khi `fetch` thành công, hay thao tác khác. QA-02 vẫn mở cho bàn phím, clipboard, rời trang và các tình huống còn lại; BASE-03 vẫn cần đối chiếu nền tảng.

## Smoke test giao diện đa kênh 04/11/2026

- APR-01 / thông báo: khi trường biên tập của mục được dùng còn dấu chưa xác minh, lỗi duyệt nêu thứ tự mục và tên trường thay vì chỉ yêu cầu kiểm tra chung. Test service kiểm tra bốn trường, test HTTP kiểm tra ghi chú; hồi quy 178/178 Python và 33/33 JavaScript đạt, test bốn trường chạy lại sau mở rộng đạt. Chưa smoke hiển thị thông báo trên UI.

- APR-01 / policy v4 qua HTTP: kho giả với ghi chú `[CHƯA XÁC MINH]` được xác nhận vẫn nhận 400 khi duyệt, revision phiên bản không đổi và xuất bị chặn; sửa ghi chú, xác nhận lại mục và phiên bản thì duyệt/xuất thành công. Fixture ban đầu chuẩn bị bằng service. Hồi quy 178/178 Python, 33/33 JavaScript đạt. Windows Computer Use liệt kê được Edge nhưng hai lần kích hoạt trả `GetCursorPos failed: Access is denied`; chưa smoke UI v4.

- APR-01 / SOURCE-03: test tái hiện mục có dấu `[CẦN KIỂM TRA]` trong tiêu đề, góc nhìn hoặc ghi chú kiểm chứng vẫn được duyệt. Sau sửa, mục được dùng bị chặn khi các trường biên tập này còn dấu chưa kiểm chứng; bỏ dấu và xác nhận lại thì duyệt được. Policy `2026-11-04-v4` yêu cầu kiểm tra lại bản duyệt cũ, trong khi archive vẫn đọc snapshot. Hồi quy 177/177 Python, 33/33 JavaScript đạt; chưa smoke giao diện policy v4.

- BASE-03: đối chiếu `normalize_post_url` cho thấy dạng Threads `/@user/post/...` chấp nhận đoạn cuối rộng hơn `/t/...`, bao gồm `a%2Fb`; đã thêm test mô tả hành vi hiện có và sửa bản đồ API. Chưa xác minh URL này tồn tại trên Meta hoặc các biểu diễn mã hóa có cùng danh tính; BASE-03 tiếp tục mở, cần đối chiếu thủ công.

- PUB-03/BASE-02: test service tái hiện `url: null` trong yêu cầu đính chính bị hiểu là hủy ghi nhận. Sau sửa, `null`, boolean, số, mảng và object bị từ chối; test service và HTTP xác nhận bản ghi, lịch sử và revision không đổi, còn chuỗi rỗng vẫn hủy theo hợp đồng. Hồi quy 175/175 Python, 33/33 JavaScript đạt; dữ liệu giả trên kho tạm.

- BASE-02 / legacy: ID tin ngoài phạm vi SQLite gửi vào API tạo draft cũ trước sửa làm ngắt kết nối; sau sửa trả 400, không tạo draft. Hồi quy 174/174 Python và 33/33 JavaScript đạt. Kiểm thử dùng kho tạm.

- BASE-02: kiểm thử HTTP ID đường dẫn vượt giới hạn SQLite và chuỗi 5.000 chữ số trên các nhóm route bản tin, mục, phiên bản, ghi nhận, bản nháp và tác vụ thu thập. Trước sửa có route ngắt kết nối hoặc trả thông báo kỹ thuật; sau sửa từ chối trước handler với 404, riêng tác vụ trả 400. Hồi quy 173/173 Python và 33/33 JavaScript đạt. Không suy rộng sang mọi trường ID trong payload.

- BASE-02 / NEWS-01: ID tin nằm ngoài phạm vi số nguyên 64-bit của SQLite trước sửa làm HTTP ngắt kết nối khi tạo bản tin; sau sửa, tạo bản tin và thêm mục đều trả 400, không thay đổi bản tin hoặc tạo bản mới. Hồi quy 172/172 Python, 33/33 JavaScript đạt. Chưa khẳng định mọi ID trên mọi route đã được kiểm tra biên.

- BASE-02: test HTTP tạo phiên bản với `platform` là mảng/object tái hiện `TypeError` và kết nối bị đóng trước sửa. Sau sửa, mảng, object, null, boolean, số và tên không hỗ trợ trả 400 JSON và không tạo phiên bản; hồi quy 171/171 Python và 33/33 JavaScript đạt. Chưa bao phủ mọi trường và tổ hợp kiểu dữ liệu của API.

- PUB-03/04, đọc đồng thời: test SQLite WAL tiêm hủy ghi nhận giữa lúc đọc danh sách và đọc sự kiện; trước sửa một bản ghi còn hiệu lực nhưng đã có sự kiện hủy trong cùng phản hồi. Sau sửa danh sách ghi nhận, sự kiện và số liệu thuộc cùng snapshot đọc. Hồi quy 170/170 Python, 33/33 JavaScript đạt; chưa smoke tình huống đồng thời qua HTTP/UI.

- DIG-02 / PUB-04, đọc đồng thời: trên SQLite WAL tạm, tiêm xóa mục giữa hai câu đọc bản tin tái hiện revision cũ đi cùng danh sách mục mới; tiêm ghi nhận giữa các câu thống kê tái hiện 0 bài đăng nhưng 1 bản tin đã ghi nhận. Sau sửa, chi tiết bản tin (bao gồm gói tư liệu) và thống kê đọc từ cùng snapshot cho từng yêu cầu. Hồi quy 169/169 Python và 33/33 JavaScript đạt; đây là test service có tiêm thay đổi, chưa thử tình huống đồng thời qua UI/HTTP.

- APR-04 / đọc đồng thời: trên SQLite WAL tạm, chèn ghi nhận giữa lúc đọc approval và đếm publication; trước sửa, phản hồi trộn `status=approved` với số đã ghi nhận là 1. Hai API đọc phiên bản và danh sách phiên bản nay mở transaction đọc để các truy vấn dùng cùng snapshot. Test thứ hai sửa bản tin giữa lúc đọc bản tin và danh sách phiên bản. Hồi quy sau sửa 167/167 Python, 33/33 JavaScript đạt. Đây là thử đồng thời có tiêm tại service, chưa smoke giao diện hoặc HTTP trong tình huống này.

- Hồi quy lại trên commit `d17d2ad`: `rtk proxy python -B -m unittest discover -s tests` đạt 165/165; `rtk proxy node --test tests/draft-state.test.js tests/source-warnings.test.js tests/request-size.test.js tests/inbox-utils.test.js tests/correction-ui.test.js` đạt 33/33. Các kiểm thử này không thay thế smoke UI; lần kết nối công cụ điều khiển trình duyệt gần nhất hết thời gian chờ.

- QA-02 / phản hồi đồng thời khi đổi kho: test handler giả trì hoãn khôi phục phiên, sau đó phát hiện đổi thư mục trước khi phản hồi cũ tới; mã trước sửa ẩn cảnh báo và thay token. Sau sửa, phản hồi muộn bị từ chối, cảnh báo và token cũ được giữ. Test riêng trì hoãn cập nhật trạng thái xác nhận cũng không áp dụng dữ liệu muộn sau cảnh báo. Hồi quy trước sửa 165 Python / 31 JavaScript, sau sửa 165 Python / 33 JavaScript. Chưa smoke UI hoặc kiểm tra DB khác cùng đường dẫn; không hủy request đã gửi.

- QA-02 / bảo vệ đổi kho: test handler tái hiện cập nhật trạng thái nền nhận thư mục khác và ghi đè thư mục/token cũ; sau sửa, giữ trạng thái và nội dung, hiện cảnh báo và chặn POST tiếp theo cho tới khi tải lại. Khôi phục phiên cũng chặn khi phát hiện thư mục khác. Trước sửa 165 Python / 30 JavaScript, sau sửa 165 Python / 31 JavaScript đạt. Chưa thử giao diện thật; không phát hiện được thay thế DB cùng đường dẫn hoặc dừng request đã gửi.

- QA-02 / PUB-02/04, phản hồi bị mất: test HTTP trên server thật với kho SQLite tạm đóng socket ngay sau khi handler đã ghi và trước khi trả kết quả, lần lượt cho ghi nhận URL X giả và số liệu. Client nhận `RemoteDisconnected`; gửi lại cùng payload và khóa nhận bản ghi đã có, tổng ghi nhận vẫn là một và số lượt số liệu là hai (một lượt có sẵn và một lượt vừa thử). Hồi quy 165/165 Python đạt. Lỗi socket được tiêm trong test, chưa mô phỏng mạng hệ điều hành hay xác nhận luồng thử lại qua trình duyệt; khóa số liệu trong trang mất sau tải lại, cần đối chiếu lịch sử trước khi gửi lại.

- QA-02 / kiểm thử HTTP phiên: với SQLite tạm, dừng server và tạo server mới dùng cùng kho trên cổng thử mới; chuyển tên cookie cũ sang cổng mới để mô phỏng thông tin phiên cũ. POST với cookie cũ bị 401, cookie mới cùng CSRF cũ bị 403, revision chưa thay đổi. Lấy cookie và CSRF mới qua `/` và `/api/state`, lưu tiêu đề thử thành công; gửi lại revision cũ nhận 409. Hồi quy Python 165/165. Đây là kiểm thử server thật qua HTTP, không chứng minh giao diện thực hiện các bước hoặc tình huống phản hồi bị mất.

- QA-02 / khôi phục phiên: thêm vùng thông báo và nút khôi phục kết nối khi API trả 401/403. Nút xin phiên mới và đọc trạng thái mà không tải lại trang, kiểm tra đường dẫn thư mục dữ liệu và không tự gửi lại thao tác; người dùng phải kiểm tra dữ liệu/lịch sử trước khi chủ động lưu lại. Test handler giả kiểm tra giữ nội dung/cờ chưa lưu, từ chối kho khác và không gửi POST. Đường dẫn giống nhau không chứng minh cơ sở dữ liệu không bị thay thế; nếu đã thay kho, sao chép nội dung và tải lại. Hồi quy trước sửa 164 Python / 29 JavaScript, sau sửa 164 Python / 30 JavaScript. Chưa smoke phiên bản mới trên trình duyệt vì công cụ điều khiển hết thời gian chờ; chưa thử phản hồi bị mất sau khi ghi thành công.

- QA-02 / mất kết nối: trên Edge với bản sao fixture riêng, nhập tiêu đề giả chưa lưu cho bản tin #2, dừng server trước khi bấm lưu. Giao diện báo mất kết nối và giữ nguyên giá trị trong ô. Khởi động lại server cùng kho, bấm lưu lại trên trang cũ nhận thông báo “Yêu cầu không thuộc phiên hiện tại. Hãy tải lại trang.” do phiên bảo mật đã đổi. Giá trị vẫn còn trong ô, nhưng tải lại có thể làm mất phần chưa lưu; cần sao chép nội dung ra nơi an toàn trước khi tải lại. Chưa có cơ chế khôi phục phiên và lưu lại mà không tải trang; cần thiết kế và kiểm thử, không coi luồng khôi phục sau restart là đạt. Lượt này dừng server trước khi gửi nên không kiểm tra trường hợp server đã ghi nhưng phản hồi bị mất.

- DIG-01/02 / QA-02, khôi phục và restart: sau lượt tạo và đổi thứ tự ba tin giả ở dưới, dùng nút sao lưu trên giao diện, khôi phục bản sao SQLite sang thư mục mới riêng, chạy server không lấy tin trên cổng thử, dừng tiến trình rồi khởi động lại với cùng thư mục đó. Mở lại bản tin #2 trên Edge: phiên bản 2 vẫn có Alpha → Charlie → Bravo và URL tương ứng `example.com/qa-a`, `qa-c`, `qa-b`. Kho gốc tiếp tục chạy; đây là smoke trên bản sao fixture, không phải dữ liệu vận hành, không mô phỏng mất điện hay hỏng đĩa.

- DIG-01/02 / QA-02: trên Edge với kho fixture tạm, dùng Space chọn ba tin giả Alpha, Bravo, Charlie; lọc `Alpha` còn một tin hiển thị, hai tin đã chọn đang ẩn và nút vẫn báo 3/10. Dùng Enter tạo bản tin #2, giao diện giữ thứ tự chọn và URL tương ứng `example.com/qa-a`, `qa-b`, `qa-c`. Dùng Enter đưa Charlie lên: thứ tự Alpha → Charlie → Bravo, tiêu điểm theo nút của Charlie; sau tải lại trang và mở lại bản tin, thứ tự và ba URL vẫn đúng. Các mục chưa được xác nhận kiểm chứng. Đây là dữ liệu giả; không kiểm tra restart server trong lượt này vì server dùng thư mục fixture tạm gắn với tiến trình. Test service về restart là bằng chứng riêng, không thay thế thao tác restart server qua UI.

- FIX-03 / URL-04: chuyển xác nhận bài legacy vào trang, hiển thị bài, Page, URL và yêu cầu xác nhận lại khi URL hoặc bản nháp thay đổi. Trên Edge với kho giả, URL sai miền và trang chủ bị từ chối, bài vẫn đã duyệt và số bài ghi nhận là 0; đổi URL ẩn xác nhận. Sau đó xác nhận URL Facebook giả hợp lệ, giao diện hiển thị bài đã ghi nhận và đúng URL. Chỉ dùng fixture, không gửi yêu cầu đăng Facebook. Node test chạy handler thật trên DOM/API giả kiểm tra thay URL/revision và giữ URL sau lỗi; chưa bao phủ toàn bộ bàn phím và lỗi kết nối thực.
- Trước sửa: 164/164 Python và 28/28 JavaScript; test mới thất bại trên hành vi hộp thoại cũ. Sau sửa: 164/164 Python và 29/29 JavaScript.
- FIX-03 / URL-04: trên trình duyệt tích hợp và kho fixture, tạo rồi duyệt bài legacy giả; bấm ghi nhận khi ô URL trống. Giao diện báo cần nhập liên kết Facebook, bài vẫn ở trạng thái đã duyệt và bộ đếm bài cũ đã ghi nhận là 0. Các URL sai miền/trang chủ đã được kiểm tra ở service trong `test_invalid_publication_url_does_not_change_draft_or_counts`; chưa thử hai URL sai này qua giao diện. Bằng chứng thuộc nhánh 0.4, không phải bản phát hành 0.3.1 độc lập.
- FIX-03 / bản độc lập 0.3.1: nhánh `codex/legacy-url-hotfix-031` từ `main`, commit `a042339`. Trước sửa 88/88 Python đạt; test JavaScript mới thất bại khi helper chưa tồn tại. Sau sửa 89/89 Python và 2/2 JavaScript đạt; test HTTP xác nhận helper được phục vụ và nạp trước ứng dụng. Test JS kiểm tra bind/reset URL theo draft, không thay thế smoke toàn bộ handler.
- Smoke 0.3.1 trên trình duyệt tích hợp với kho SQLite giả: mở bài đã duyệt, nhập URL giả và chọn bài khác; cảnh báo thay đổi chưa lưu xuất hiện. Công cụ điều khiển bị kẹt tại hộp thoại xác nhận nên chưa xác minh chuyển bài sau xác nhận, ghi nhận hay mở lại URL trên giao diện. URL-01…04 và gate FIX-03 của bản độc lập vẫn cần hoàn tất; không đăng Facebook và không dùng dữ liệu vận hành.
- Smoke bổ sung 04/11 trên hotfix `4680ee1`, kho SQLite giả mới: điều hướng tới bài đã duyệt và bấm ghi nhận với URL trống; thông báo yêu cầu nhập URL xuất hiện, bài vẫn hiển thị đã duyệt và số ghi nhận là 0. Nhập URL Facebook giả, hộp xác nhận hiển thị đúng tên bài, Page và URL. Công cụ không lấy được hộp thoại để chọn tiếp và hết thời gian khi đọc lại trạng thái; chưa có bằng chứng ghi nhận hoặc từ chối các URL sai qua UI. Không gửi bài lên Facebook; FIX-03 vẫn mở.
- Sau khi mở lại Codex, thử Edge trên kho giả mới theo đồng ý của người dùng: hộp xác nhận ghi nhận URL giả được nhận diện là `confirm`, nhưng thao tác chấp nhận hết thời gian chờ. Thẻ khác trên cùng kho vẫn hiển thị hai bài đã duyệt và 0 bài ghi nhận. Cảnh báo chuyển bài có URL chưa lưu cũng được nhận diện là `confirm`, nhưng thao tác chấp nhận tiếp tục hết thời gian. Chưa chứng minh được URL-01…03 hoặc kết quả lựa chọn xác nhận; FIX-03 vẫn mở. Không đăng mạng xã hội.
- **FIX-03 / URL-01…04, ngày 04/11/2026:** Người dùng tự thao tác bốn bước trên Edge với kho SQLite giả của nhánh `codex/legacy-url-hotfix-031` tại `4680ee1` và xác nhận cả bốn đạt: hủy và đồng ý chuyển bài có URL nhập dở; ghi nhận URL giả cho Bài thử 1; kiểm tra Bài thử 0 có ô URL rỗng, mở lại Bài thử 1 thấy URL đã lưu; hai URL sai bị từ chối. Sau đó, đọc API của chính kho thử xác nhận Bài thử 1 `published`, revision 5, URL `https://www.facebook.com/page/posts/123456789`, một sự kiện ghi nhận; Bài thử 0 `approved`, revision 4, URL rỗng; tổng một lượt ghi nhận. Việc hủy/chuyển và kiểm tra lỗi URL dựa trên báo cáo thao tác của người dùng, không phải bằng chứng điều khiển tự động. Không có bài đăng mạng xã hội.
- Hồi quy bản độc lập tại `4680ee1`: 89/89 Python và 6/6 JavaScript đạt. Đối chiếu diff với `main`: không thay đổi mã service xuất legacy hay schema/migration; thay đổi backend chỉ bổ sung tệp JS vào danh sách static. Test legacy có kiểm tra xuất trước/sau restart. FIX-03 đạt trong phạm vi fixture; chưa phát hành hoặc kiểm tra kho vận hành, và QA giao diện 0.4 vẫn mở.
- Hotfix 0.3.1 `d535012`: test helper tái hiện URL còn tồn tại khi cùng draft chuyển từ `approved` sang `draft` rồi duyệt lại; test thất bại trước sửa và đạt sau sửa. URL được xóa khi trạng thái không còn duyệt; trước khi lưu thay đổi có URL đang nhập, giao diện yêu cầu xác nhận nguy cơ mất URL. Sau sửa 89/89 Python và 3/3 JavaScript đạt; test helper không kiểm tra handler xác nhận hoặc thao tác UI, các phần này vẫn cần smoke.
- Hotfix `4680ee1`: thêm test gọi hàm `saveDraft` thật với DOM/API giả. Hủy xác nhận giữ URL và không gọi API; đồng ý gọi API một lần và xóa URL khi phản hồi giả chuyển sang `draft`; lỗi API giữ URL, trạng thái duyệt và nhả khóa. Tổng 6/6 test JavaScript của hotfix đạt. Test thay thế `setDraft` và API bằng giả lập, không chứng minh handler sự kiện đầy đủ, chuyển trạng thái server hoặc hộp thoại trong trình duyệt; smoke vẫn cần thực hiện.
- Nhánh 0.4: phát hiện cùng lỗi URL còn sót sau khi hủy duyệt; test helper và test cảnh báo lưu thất bại trên mã cũ. Đã áp dụng cùng cách xóa URL theo trạng thái và cảnh báo trước khi lưu. Hồi quy trước sửa 183/183 Python và 37/37 JavaScript; sau sửa 183/183 Python và 41/41 JavaScript. Test hàm lưu dùng DOM/API và `setDraft` giả; chưa smoke hộp thoại hay toàn bộ chuyển trạng thái qua UI. FIX-03 và QA-02 vẫn mở.
- BASE-02 / DIG-02: test mới tái hiện `source_selection` có khóa ID không thuộc danh sách, khóa viết sai hoặc giá trị `null` bị bỏ qua khi tạo bản tin; `null` cũng bị hiểu là bỏ lựa chọn khi thêm mục hay sao chép bài cũ. Trước sửa các trường hợp này không bị từ chối. Sau sửa, test service và HTTP xác nhận lỗi, không tạo bản tin, không thay bản tin/lịch sử hoặc bài cũ; lựa chọn hợp lệ và khóa được bỏ có tác dụng tương ứng. Hồi quy Python 187/187, JavaScript 41/41; riêng `test_bulletins.py` 19/19 và `test_server.py` 29/29 đạt. Chưa smoke những payload sai qua giao diện; thay đổi siết hợp đồng API đối với `null` hoặc khóa không hợp lệ, không sửa dữ liệu đã lưu.
- PUB-02/03: test service tái hiện client dùng khóa `correction_<publication_id>_<revision>` cho một đoạn khác; trước sửa, đính chính thất bại vì ràng buộc khóa duy nhất. Khóa thay thế mới dùng namespace nội bộ chứa `:`, vốn bị API từ chối trong khóa client; test kiểm tra đính chính thành công, lịch sử và số đoạn hiệu lực, retry khóa client cũ và từ chối gửi khóa nội bộ. Không sửa các khóa lịch sử; thử nghiệm dùng cơ sở dữ liệu tạm.
- Hồi quy trước sửa: 163/163 Python, 28/28 JavaScript. Sau sửa: 164/164 Python, 28/28 JavaScript. Test mới thất bại trên mã cũ với `UNIQUE constraint failed` và đạt sau sửa; chưa thử lỗi trùng khóa này qua trình duyệt hay trên kho vận hành.
- Kiểm tra số liệu chưa lưu trên trình duyệt tích hợp: nhập 303 lượt xem vào biểu mẫu Threads rồi chọn Facebook; giao diện yêu cầu lưu trước khi đổi, giữ nguyên biểu mẫu và giá trị 303. Lưu thành công, chuyển sang Facebook rồi trở lại Threads: lịch sử hiển thị cả lượt 202/3 và lượt 303 với các chỉ số còn lại chưa biết. Đây là dữ liệu giả; chưa bao phủ các thao tác rời trang hoặc mất kết nối.
- Trên kho fixture tạm, bản tin hai mục có ba phiên bản: ghi nhận URL giả Facebook và Threads qua vùng xác nhận; phiên bản X giữ một trong hai đoạn đã ghi nhận. Tổng quan hiển thị một bản tin, ba phiên bản và ba đoạn được ghi nhận.
- Nhập và xem lại số liệu: Facebook 101 lượt xem, 0 lượt thích; Threads 202 lượt xem, 3 lượt thích. Các trường không nhập hiển thị chưa biết. Liên kết và số liệu của hai kênh được đối chiếu riêng trên giao diện.
- Sau tải lại trang, tổng quan vẫn hiển thị ba đoạn; mở lại Threads thấy URL giả và số liệu 202/3. Lượt X trước đó đã thử đính chính, hủy và ghi lại cùng URL trên một trang, từ 0/2 → 1/2 → 0/2 → 1/2.
- Dữ liệu và URL chỉ là giả lập; ứng dụng không xác minh hay đăng lên mạng xã hội. Chưa kiểm tra toàn bộ hành trình ba kênh, mất mạng thật, trình đọc màn hình, mọi URL thực tế hoặc kho vận hành. QA-02 và BASE-03 tiếp tục mở.

## Phần 0.4 đang phát triển (03/11/2026)

- 04/11/2026, PUB-02 / POST-03/05: thay hộp xác nhận ghi nhận đa kênh bằng vùng xác nhận nêu đoạn, kênh và URL; sửa URL làm vô hiệu xác nhận. Trên cùng trang của kho fixture X, ghi URL giả → hủy → ghi lại cùng URL: 0/2 → 1/2 → 0/2 → 1/2, URL hiển thị đúng đoạn. Test handler kiểm tra phải xác nhận, thay URL, retry giữ key và lượt mới dùng key mới. Chưa thử mất mạng thật, mọi kênh hoặc toàn bộ thao tác bàn phím.

- 04/11/2026, PUB-02 / POST-03/05: phát hiện khóa ghi nhận theo URL còn được giữ sau phản hồi thành công trong cùng trang. Đã xóa khóa sau thành công và giữ khóa khi lỗi để thử lại; test handler giả kiểm tra lỗi → thử lại dùng cùng khóa → lần ghi mới cùng URL dùng khóa khác. Backend vẫn kiểm tra idempotency và URL hiệu lực; chưa tái hiện chuỗi ghi nhận → hủy → ghi lại qua hộp xác nhận trên trình duyệt hoặc mất mạng thật.

- 04/11/2026, PUB-03/04: phần lịch sử hiển thị tên sự kiện, lý do và liên kết thay thế; số liệu của lượt đã đính chính hoặc hủy vẫn xem được tại lượt đó. Kho fixture trên trình duyệt hiển thị các sự kiện và 10 lượt xem, 0 lượt thích của lượt cũ. Test DOM kiểm tra các giá trị này và giữ thông tin thô khi gặp sự kiện lạ hoặc payload lỗi. Hồi quy Python 163/163, JavaScript 26/26. Chưa thử mọi loại dữ liệu hỏng hay trình đọc màn hình.

- 04/11/2026, PUB-03 / QA-02: trên kho fixture X hai đoạn, hủy lần lượt hai ghi nhận giả qua biểu mẫu. Trạng thái chuyển 2/2 → 1/2 → 0/2; URL đoạn còn lại giữ đúng sau lần hủy đầu, lịch sử giữ URL và lý do, nội dung phiên bản vẫn bị khóa sau khi hủy cả hai. Mở lại trong thẻ mới vẫn thấy 0/2 và khóa. Bổ sung tên truy cập phân biệt ô URL cho từng đoạn, kiểm tra trên cây accessibility của trình duyệt và test DOM giả. Chưa thử trình đọc màn hình, mọi kênh hoặc kết nối bị gián đoạn.

- 04/11/2026, PUB-03 / QA-02: trên trình duyệt tích hợp, kho fixture X hai đoạn, biểu mẫu đính chính chặn lưu khi chưa xác nhận; URL trùng đoạn khác hiện thông báo và liên kết đối soát. Sửa URL làm bỏ xác nhận, sau xác nhận lại đã lưu URL giả mới cho đoạn 1, đoạn 2 giữ nguyên; lịch sử hiển thị URL cũ và lý do. Test handler kiểm tra giữ dữ liệu khi lỗi, bảo vệ chưa lưu, yêu cầu xác nhận và xác nhận lại sau sửa. Chưa thử đính chính mọi kênh, hủy ghi nhận qua UI hoặc mất mạng thật.

- 04/11/2026, PUB-04 / QA-02: thay chuỗi prompt bằng biểu mẫu số liệu có nhãn, nút lưu và bỏ. Trên trình duyệt tích hợp với kho fixture, phát hiện sự kiện nhập làm vùng phiên bản bị đánh dấu sửa và chặn lưu; sau sửa, nhập 10 lượt xem, 0 lượt thích, các trường còn lại để trống và lưu thành công. Mục số liệu hiển thị 10, 0 và “chưa biết” đúng trường. Test handler giả kiểm tra giữ dữ liệu khi lỗi, key thử lại, bỏ thay đổi và phân biệt sự kiện số liệu với sửa phiên bản. Chưa thử mất mạng thật, mọi kênh hoặc toàn bộ QA giao diện.

- QA-02 / POST-04/06: trình duyệt tích hợp trên kho fixture riêng có phiên bản X hai đoạn, đoạn đầu được chuẩn bị sẵn là đã ghi nhận. Nhập URL giả vào đoạn hai rồi bấm nhập số liệu đoạn một: giao diện giữ URL đang nhập và báo “Hãy lưu các thay đổi khác trước khi nhập số liệu.” Không ghi nhận hay đăng bài thật. Chưa kiểm tra lưu số liệu qua các hộp thoại, đổi kênh hoặc rời trang ở lượt này; QA-02 vẫn mở.
- POST-05 / BASE-03: test service trên fixture Threads từ chối đính chính sang alias cùng bài, rollback khi alias thuộc bài khác, sau đó sửa, hủy và ghi lại URL được giải phóng; kiểm tra lịch sử và khóa nội dung. Python 163/163, JS 20/20. Đây là hành vi theo quy tắc đối chiếu shortcode nội bộ, chưa kiểm chứng luồng qua giao diện hoặc tài khoản thật.
- BASE-03 / PUB-01/02: đối chiếu [Meta Embeds](https://github.com/meta/meta-embeds-for-wordpress/blob/main/README.md), bổ sung URL Threads `/t/{shortcode}`; giữ host chuẩn và bỏ query, đối chiếu cùng shortcode với dạng `/@user/post/{shortcode}`. Test hai chiều ghi nhận trùng, đích xung đột và URL sai; baseline variants 33/33, sau sửa Python 162/162, JS 20/20. Dữ liệu giả, không truy cập bài thật; nguồn Meta nói về nhúng, chưa chứng minh mọi dạng URL hoặc tính duy nhất của shortcode. Chưa đóng BASE-03.
- MIG-04 / QA-03: với schema 4, restore kiểm tra thêm các bảng và tên cột legacy cần thiết; không ép kiểu/ràng buộc legacy phải giống cấu trúc tạo mới. Fixture thiếu bảng hoặc cột legacy bị từ chối; fixture schema 3 và hai fixture mô phỏng schema 1/2 sau nâng cấp, backup và restore vẫn giữ đầu ra legacy. Baseline migration 12/12, sau sửa Python 161/161, JS 20/20. Chưa kiểm tra toàn bộ ràng buộc hay payload legacy; chưa thử bản sao vận hành được phép.
- MIG-04 / QA-03: restore schema 4 đối chiếu cột của tám bảng mới, khóa ngoại và chỉ mục unique với schema mã hiện tại, rồi chạy `foreign_key_check` trước khi tạo thư mục đích. Test fixture lần lượt thiếu cột, thiếu FK, thiếu chỉ mục, chỉ mục sai điều kiện và bản ghi mồ côi; tất cả bị từ chối dù `integrity_check` trả `ok`, bản nguồn còn nguyên và đích chưa tạo. Baseline migration 11/11; sau sửa Python 161/161, JS 20/20. Schema cũ 1–3 vẫn dùng kiểm tra trước đây; chưa kiểm tra tất cả ngữ nghĩa payload hoặc chạy trên bản sao vận hành được phép.
- SOURCE-02: thông báo duyệt thất bại do hash trích đoạn nêu thứ tự mục và nguồn; hướng dẫn API mô tả cách thay nguồn khi mục chỉ còn một nguồn. Test service kiểm tra nội dung lỗi; baseline variants 33/33, sau sửa Python 160/160, JS 20/20. Chưa kiểm tra thông báo qua trình duyệt.
- SOURCE-01/02 / APR-01: trước khi duyệt mới, đối chiếu SHA-256 trích đoạn với `excerpt_hash` của các nguồn được dùng; nếu sai, trả lỗi và không tạo duyệt. Test fixture giả lập hash sai, hash đúng và hash sai ở mục không dùng; baseline variants 32/32, sau sửa Python 160/160, JS 20/20 và variants 33/33 sau mở rộng. Không kiểm tra tính thật của nguồn, không thay đổi hay rà soát các bản duyệt đã có; chưa smoke lỗi qua giao diện.
- NEWS-04: hai mục có cùng URL nguồn nhưng ID snapshot riêng; bỏ mục thứ nhất, mở lại kho fixture rồi đối chiếu ID và toàn bộ nguồn của mục còn lại, gói tư liệu và URL trong preview X. Test bulletin 15/15, toàn bộ Python 159/159 và JS 20/20 đạt. Chưa thao tác trên giao diện hoặc thử mọi đường sửa nguồn.
- SOURCE-01/02: khi cùng URL được cập nhật bằng dữ liệu không kèm dấu vết thu thập, bỏ evidence cũ khỏi bản nguồn hiện hành thay vì gắn hash cũ vào trích đoạn mới. Test fixture tái hiện cập nhật API → RSS, kiểm tra bản tin đã tạo giữ nguyên snapshot và bản tin tạo sau không nhận hash cũ; baseline bulletin 13/13, sau sửa Python 158/158, JS 20/20. Không quét hoặc tự sửa evidence đã lưu trước đó; chưa thử với nguồn thật hoặc kho vận hành.
- FMT-03 / TEXT-04: sửa đề xuất chia đoạn làm mất các dòng trống liên tiếp nằm bên trong đoạn. Test fixture kiểm tra cả trường hợp không cần chia và trường hợp chia thành hai đoạn với nhiều dòng trống bên trong mỗi đoạn; khoảng trắng ở ranh giới đoạn vẫn được cắt bởi `.strip()` như trước. Baseline variants 31/31; sau sửa Python 157/157, JS 20/20. Chưa smoke qua trình duyệt.
- PUB-01/04: thời gian ghi nhận và quan sát mới chuẩn hóa UTC; test service so sánh hai offset cùng thời điểm, retry bản ghi cũ giữ offset và hash cũ, từ chối thời gian khác và giá trị vượt phạm vi UTC; test HTTP đối chiếu thời điểm trả về. Baseline variants 30/30; sau sửa toàn bộ Python 156/156, JS 20/20. Kho fixture, không sửa lịch sử cũ hoặc dữ liệu vận hành; chưa smoke giao diện.
- QA-02, thử lại trên Windows: khởi tạo server riêng với bản tin fixture và phiên bản X hai đoạn đã duyệt; trình duyệt tích hợp không trả trạng thái trong 20 giây, còn Windows Computer Use báo `GetCursorPos failed: Access is denied` khi kích hoạt Edge và vẫn lỗi sau một lần chọn lại cửa sổ. Không thực hiện được thao tác ghi nhận/đính chính qua giao diện; server fixture đã dừng. Không dùng kho vận hành.
- BASE-03: ngày 03/11/2026, đối chiếu lại [hướng dẫn đăng của X](https://help.x.com/en/using-x/how-to-post) xác nhận giới hạn bài thường 280 ký tự, và [hướng dẫn liên kết của X](https://help.x.com/en/using-twitter/how-to-tweet-a-link.html) mô tả URL chiếm 23 ký tự. Đây là bằng chứng tài liệu, chưa đối chiếu bộ đếm thực tế cho mọi emoji và URL hoặc xác minh cách đếm Threads.
- PUB-04: bổ sung key tùy chọn để thử lại số liệu trong cùng trang; kiểm thử service hai yêu cầu đồng thời, key trùng với nội dung khác, key sai; handler giả kiểm tra giữ key khi thử lại và đổi key khi đổi dữ liệu; HTTP kiểm tra retry, 409 và retry sau hủy. Baseline variants 29/29, JS 20/20; sau sửa toàn bộ Python 155/155, JS 20/20. Dữ liệu fixture, chưa smoke trình duyệt hoặc mô phỏng mất mạng thật. Key không tồn tại sau tải lại; cần đối chiếu lịch sử khi kết quả lưu không rõ.
- PUB-04 / QA-02: phần số liệu đang nhập được đánh dấu chưa lưu và giữ lại giá trị, thời điểm, ghi chú sau khi hủy giữa chừng hoặc API báo lỗi; có thể nhập tiếp hoặc bỏ. Lưu phần khác, ghi nhận và chuyển phiên bản kiểm tra trạng thái này; khi rời trang dùng cảnh báo chưa lưu hiện có. Test handler trong DOM/API giả kiểm tra hủy, thử tiếp giữ giá trị, lỗi thời điểm, ghi chú và thao tác bỏ. Baseline JS 19/19; sau sửa Python 154/154, JS 20/20. Nếu mất kết nối, kết quả lưu có thể không rõ: giao diện nhắc kiểm tra số liệu trước khi thử lại để tránh ghi hai lần. Chưa smoke trình duyệt; phần chưa lưu bị bỏ nếu người dùng xác nhận rời trang/tải lại.
- PUB-04 / POST-06 / QA-03: test handler X với DOM/API giả kiểm tra thứ tự tám giá trị, `0`/`null` và hiển thị lượt chia sẻ cũ. Test HTTP ghi/đọc `replies`/`reposts`/`quotes`, chặn số âm không tạo thêm số liệu; test backup/restore kho giả đối chiếu ba trường mới cùng các bản ghi cũ. Toàn bộ Python 154/154, JS 19/19. Chưa kiểm tra biểu mẫu thực tế trên trình duyệt hoặc bản sao vận hành.
- PUB-04 / POST-06: bổ sung trường số liệu nhập tay `replies`, `reposts`, `quotes`; biểu mẫu dùng nhãn và tập trường theo kênh, vẫn hiển thị giá trị cũ ngoài tập mặc định nếu đã có. Test kiểm tra `0`, `null`, giới hạn, kiểu sai không lưu một phần, đọc số liệu cũ/mới và chọn nhãn; baseline variants 28/28, JS 17/17; sau sửa Python 154/154, JS 18/18. Không kết nối API nền tảng, không bảo đảm mọi tài khoản đều hiển thị các chỉ số này. Chưa smoke biểu mẫu trên trình duyệt.
- PUB-03 / POST-04/05: `tests/correction-ui.test.js` chạy nguyên `app.js` trong môi trường Node với DOM và API giả. Test kích hoạt handler thật: nhập lý do rồi hủy nhập URL, xác nhận trạng thái chưa lưu và sự kiện `beforeunload`, từ chối rời trang, thử lại với API báo URL sai, kiểm tra lý do/URL còn hiển thị và bỏ đính chính. Không cắt hàm từ source. Sau bổ sung Python 153/153, JavaScript 17/17. Đây là mô phỏng, chưa kiểm chứng hộp thoại, hiển thị hay luồng thành công trên trình duyệt; phiên điều khiển trình duyệt không phản hồi khi thử lại.
- PUB-03 / POST-05: phần đính chính đang nhập được đánh dấu chưa lưu ngay sau khi nhập lý do; có nút bỏ, được dùng lại khi thử tiếp. Lưu phần khác và ghi nhận đoạn khác kiểm tra phần đính chính đang chờ; cơ chế cảnh báo rời trang/tải lại và chặn đổi phiên bản dùng trạng thái chưa lưu hiện có. Test JS kiểm tra phép xác định phần sửa khác và URL chờ, kể cả khi bỏ hoặc thử lại đính chính. Baseline JS 15/15, sau sửa Python 153/153 và JS 16/16. Đây là kiểm tra helper và hồi quy, chưa kiểm chứng toàn bộ thao tác/cảnh báo qua trình duyệt do phiên trước bị kẹt ở hộp thoại. Nếu người dùng xác nhận rời trang hoặc tải lại, nội dung chưa lưu vẫn bị bỏ; không lưu vào cơ sở dữ liệu.
- PUB-03 / POST-05: khi đính chính thất bại vì URL không hợp lệ, lỗi kết nối hoặc xung đột, giữ lý do và URL trong cảnh báo tại thẻ hiện tại và dùng lại làm giá trị mặc định khi thử lại; có liên kết đối soát nếu server trả đích hợp lệ. Thông báo nhắc kiểm tra trạng thái trước khi thử lại vì lỗi kết nối có thể xảy ra sau khi server đã lưu. Test JS kiểm tra dữ liệu cảnh báo cho lỗi thông thường, xung đột và hành vi cũ của lỗi ghi nhận; baseline JS 14/14, sau sửa Python 153/153 và JS 15/15. Trạng thái này chỉ nằm trong trang hiện tại, không được lưu sau tải lại hay chuyển phiên bản. Chưa thử trọn luồng đính chính qua giao diện: công cụ điều khiển bị gián đoạn tại hộp xác nhận ghi nhận dữ liệu giả; không kết luận đã ghi nhận thành công.
- QA-02 / NEWS-03: trên trình duyệt tích hợp với kho demo tạm, dùng Space chọn ba tin và Enter tạo bản tin; dùng Enter đổi thứ tự, tải lại trang và mở lại thấy thứ tự được lưu. Trước sửa, sau đổi thứ tự tiêu điểm rơi về đầu trang, nút chỉ có tên mũi tên. Sau sửa, nút có tên gồm mục và hướng; thử chuyển mục từ vị trí 3 lên 2 rồi tiếp tục lên 1 bằng Enter, tiêu điểm theo đúng mục và chuyển sang nút xuống khi đã ở đầu danh sách. Test JS kiểm tra chọn nút cùng hướng hoặc hướng còn lại tại biên. Baseline JS 13/13; sau sửa Python 153/153, JS 14/14. Chưa kiểm tra mọi thao tác bàn phím, trình đọc màn hình hoặc khởi động lại server trong lượt này.
- QA-03 / NEWS-03: test liên thông trên kho giả tạo bản tin ba mục và đảo thứ tự, biên tập/duyệt ba phiên bản, ghi nhận một trong ba đoạn X và nhập số liệu 0/`null`, sau đó sao lưu. Sửa nguồn dữ liệu thử sau sao lưu rồi khôi phục vào thư mục mới: bản tin, thứ tự, ID nguồn, packet, ba phiên bản, export, archive, lịch sử, tiến độ và số liệu khớp thời điểm sao lưu. Trước thêm: bulletin 12/12, migration 11/11; sau thêm: toàn bộ Python 153/153 và JS 13/13. Chưa thay thế migration/restore trên bản sao dữ liệu vận hành được phép hoặc kiểm thử giao diện.
- APPROVE-03: tái hiện snapshot không phải JSON khiến HTTP đóng kết nối; bổ sung xác minh hash và cấu trúc cần đọc trước khi hiển thị tiến độ hoặc xuất bản duyệt. Test service thử JSON hỏng, hash không khớp, cấu trúc thiếu nhưng hash khớp; kiểm tra đọc danh sách/chi tiết, export/archive và ghi nhận bị từ chối, không có publication mới và snapshot không bị sửa; khôi phục snapshot thử thì xuất lại được. HTTP kiểm tra các đường đọc trả 400 có thông báo. Trước sửa variants 27/27, HTTP 18/18, JS 13/13; sau sửa toàn bộ Python 152/152 và JS 13/13. Đây là kiểm tra trên kho giả, không chứng minh xử lý mọi dạng hỏng database hoặc thay thế backup.
- FMT-02 / BASE-03: đưa cảnh báo giới hạn lên vùng phiên bản để thấy trước cả khi bỏ qua xem trước. Test JS kiểm tra thông điệp cả ba kênh; trên trình duyệt tích hợp với kho giả, bản Threads hiển thị cảnh báo ngay trên phần biên tập và các nút xuất. Trước sửa variants 27/27, JS 12/12; sau sửa Python 151/151, JS 13/13. Đối chiếu lại [X](https://docs.x.com/fundamentals/counting-characters) và [Meta](https://about.fb.com/news/2023/07/introducing-threads-new-app-text-sharing/): X mô tả bộ đếm trọng số, Meta công bố bài Threads tối đa 500 ký tự. Chưa xác minh quy tắc đếm Threads với mọi emoji, tính năng thực tế của tài khoản hoặc UI Facebook/X trong lượt này.
- SAFE-01: test HTTP liệt kê 14 route POST bản tin, mục, phiên bản, xuất bản thủ công và sao chép bài cũ. Mỗi route thử thiếu/sai cookie, thiếu/sai CSRF, thiếu/sai Origin và sai Host; kiểm tra hàm nghiệp vụ chưa được gọi, sau đó thử header hợp lệ để xác nhận đúng route đi tới đúng hàm giả lập. Trước thêm: HTTP 17/17; sau thêm: toàn bộ Python 151/151, JS 12/12. Danh sách route là danh sách tường minh, cần cập nhật test nếu bổ sung route mới; đây không thay thế kiểm thử trình duyệt hay kiểm tra dữ liệu thật.
- FMT-03/FMT-04: test đơn vị cảnh báo theo số mục chọn; trên trình duyệt tích hợp và kho giả, đoạn chứa hai mục hiện cảnh báo, bỏ chọn một mục làm cảnh báo ẩn, chọn lại làm cảnh báo hiện. Trước sửa variants 27/27, JS 11/11; sau sửa Python 150/150 và JS 12/12. Chưa kiểm chứng sự liên quan ngữ nghĩa hay bộ đếm thực tế trên nền tảng.
- PUB-02: kiểm thử đơn vị tạo/đọc liên kết đích và từ chối ID sai; trên trình duyệt tích hợp và kho giả, mở URL đích đa kênh chọn đúng bản tin, phiên bản và đoạn đang giữ liên kết, mở URL bài cũ chọn đúng bài và tập trung liên kết đã ghi nhận. Giao diện đặt cảnh báo và liên kết thẻ mới tại lỗi; đính chính lỗi giữ lý do và URL trong cảnh báo. Chưa kiểm tra từ thao tác ghi nhận qua hộp xác nhận đến nhấn liên kết hoặc kiểm tra giữ nội dung trên hai thẻ; chưa thử trên kho vận hành. Trước sửa: variants 27/27, HTTP 17/17, JS 10/10; sau sửa Python 150/150 và JS 11/11.
- PUB-02: kiểm tra định danh đối tượng giữ URL ở cả hai chiều legacy/đa kênh, URL trùng trong cùng phiên bản và phản hồi HTTP 409; kiểm tra đính chính trùng giữ nguyên bản ghi, lịch sử và phiên bản. Giao diện hiện hiển thị ID trong thông báo tạm nhưng chưa dẫn trực tiếp tới bản ghi; chưa kiểm thử hành vi này trên trình duyệt.
- PUB-02: thêm overlay chỉ đọc để phát hiện nhóm URL Facebook trùng trong các bài cũ, hiển thị ID và URL gốc ở trang bản tin. Test service kiểm tra nhóm URL validator nhận diện, nhóm ngoài validator có đường dẫn/query trùng sau chuẩn hóa, và so sánh từng hàng draft trước/sau khi đọc. Test HTTP kiểm tra yêu cầu phiên và danh sách nhóm. Trên trình duyệt tích hợp với kho giả, hai bài cũ cùng URL hiện trong một nhóm. Trước sửa test variants 26/26, HTTP 16/16; sau sửa toàn bộ Python 150/150, JS 10/10 đạt. Các dạng URL không thể đối chiếu vẫn có thể trùng; không truy cập mạng xã hội và không thay đổi DB vận hành.
- BASE-02: thêm test HTTP trên kho tạm, chuẩn bị bản tin/phiên bản hai đoạn đã duyệt bằng service rồi gọi API đọc chi tiết, danh sách, preview, export, archive, ghi nhận, số liệu và hủy. Đối chiếu nội dung export với preview/archive, `publication_progress` 0/2 → 1/2 → 0/2, khóa còn sau hủy, `active`, `null`/0, payload sự kiện/số liệu và snapshot lịch sử là chuỗi JSON. Test HTTP riêng trước thêm 15/15, sau thêm 16/16; toàn bộ Python 148/148 và JavaScript 10/10 đạt. Đây là một vòng đời dữ liệu giả, không kiểm tra mọi schema/lỗi hoặc thao tác qua giao diện; không gọi nền tảng xã hội.
- POST-04/05, thử tiếp trên trình duyệt tích hợp và kho tạm tạo bằng fixture service hai đoạn X: nhập `https://x.com/test/status/12345` vào đoạn một và bấm ghi nhận; hộp xác nhận hiển thị đúng đoạn, kênh và URL giả. Điều khiển trình duyệt bị kẹt tại hộp thoại, không xác nhận được; GET danh sách publication bằng phiên HTTP riêng trả `[]`, nên không tính là ghi nhận thành công. Chưa thử hủy, ghi lại hay reload ở lượt này; không đăng thật và không tác động kho vận hành.
- PILOT-01 lượt 3: kho demo tạm mới trên trình duyệt tích hợp; chọn ba tin, biên tập và xác nhận ba mục bằng dữ liệu giả, tạo phiên bản X, dùng đề xuất chia đoạn, lưu, xác nhận checklist, duyệt và tải tệp. Văn bản tiếng Việt dài được chia thành năm đoạn; kiểm tra tệp UTF-8 thấy năm đoạn, số thứ tự, nội dung và ba URL nguồn ở mỗi đoạn khớp các ô bản duyệt, phân tách tệp bằng `---`. Mất 87,0 giây từ chọn tin đến tải xong, gồm cả thời gian điều khiển công cụ và suy nghĩ. Vấn đề biên tập: đề xuất giữ cả ba mục và cả ba nguồn trên mọi đoạn, kể cả đoạn chỉ bàn về một mục, làm đầu ra dài và cần người biên tập rà lại liên hệ nguồn. Đây là dữ liệu và xác nhận giả; không kiểm chứng nguồn thật, bộ đếm X thực tế hoặc đăng bài. Cùng hai lượt bên dưới, đã có ba lượt thử theo phạm vi PILOT-01; chưa thay thế QA Windows, kiểm chứng nền tảng và chấp thuận triển khai.
- PILOT-01: trên trình duyệt tích hợp và kho demo tạm mới, thực hiện từ chọn tin tới soạn mục, lưu khẳng định, xác nhận giả lập, tạo phiên bản, duyệt và tải `.txt`. Lượt 1 chọn một tin, viết tiếng Việt, xuất Facebook một đoạn trong 56,9 giây; lượt 2 chọn hai tin, viết tiếng Việt/Anh, xuất Threads một đoạn trong 56,7 giây. Hai tệp UTF-8 được đọc lại và khớp văn bản đã duyệt cùng một hoặc hai URL `example.com`. Thời gian đo từ chọn tin tới khi tải xong, bao gồm thời gian điều khiển công cụ và suy nghĩ giữa thao tác, không phải benchmark người dùng. Toàn bộ tin, khẳng định và checklist là giả lập, không kiểm chứng nguồn thật, không đăng. Hai lượt chưa đủ ba pilot; còn cần bản X với số mục/độ dài khác và kiểm tra giới hạn nền tảng, QA Windows và quyết định triển khai.
- Hướng dẫn trong giao diện được cập nhật cho bản 0.4 đang phát triển: tự viết hoặc dùng AI là lựa chọn, có ba kênh và người dùng tự đăng. Test HTTP kiểm tra văn bản mới, CSP, khu vực bản tin và liên kết ngoài an toàn; test hồi quy cho các thành phần cũ đạt trước sửa. Sau sửa 147/147 Python và 10/10 JavaScript đạt. Phiên điều khiển Edge không phản hồi khi mở kho thử nên chưa smoke giao diện mới; chưa bắt đầu hay đo lượt pilot.
- Kiểm tra clipboard thông thường trên Edge với server không thay Permissions-Policy và bản X đã duyệt trong kho tạm: nút sao chép báo thành công; Ctrl+V vào ô thử trên trang và tab Notepad trống đều nhận đúng văn bản, xuống dòng và hai URL nguồn. Đây là một đoạn tiếng Việt dùng URL giả; không lưu ô thử hay tệp và không đăng. Kết quả bổ sung cho các lượt trước mà công cụ không đọc được clipboard, không chứng minh mọi trình duyệt hoặc mọi loại nội dung.
- Kiểm tra fallback clipboard trên Edge, với bản X đã duyệt trong kho tạm và server thử bổ sung `Permissions-Policy: clipboard-write=()` để từ chối API ghi clipboard: nút sao chép mở hộp thủ công chứa đúng đoạn và hai URL nguồn; ô được focus và chọn đủ 94 ký tự. Nhấn Ctrl+C rồi Ctrl+V vào ô lời mở của cùng kho thử cho nội dung và xuống dòng khớp; không lưu ô thử, không đăng. Đây là thử dán trong cùng trình duyệt khi quyền bị từ chối, chưa chứng minh nhánh `navigator.clipboard.writeText` thành công hoặc dán vào ứng dụng khác.
- SOURCE-03: trên Edge với kho tạm, tiêu đề nguồn bổ sung thủ công chứa `<img src=x onerror=alert(1)>` hiển thị thành chữ trong liên kết; kiểm tra DOM của liên kết thấy không có phần tử con, HTML được escape và có cảnh báo ghi chú ngắn. Test service đưa chỉ dẫn giả cùng chuỗi giống dấu kết thúc vào ghi chú nguồn: JSON trong gói vẫn giải mã được, giữ nguyên dữ liệu và mục chưa được xác nhận; phần hướng dẫn nêu không làm theo yêu cầu trong nguồn. Không chạy model, không chứng minh model bên ngoài sẽ tuân thủ phân cách hoặc mọi dạng HTML đều an toàn. Bộ hồi quy sau bổ sung: 146/146 Python, 10/10 JavaScript đạt.
- Test HTTP tạo bản tin với JSON UTF-8 đúng 128.000 byte (có tiếng Việt và emoji): trả 201, giữ đúng tiêu đề và tin đã chọn; tăng một byte trả 413, bản tin đã lưu không đổi và không tạo thêm bản tin. Phần đệm là trường không sử dụng, nhằm kiểm tra kích thước request chứ không kiểm tra giới hạn nội dung từng trường. Bộ hồi quy sau bổ sung: 145/145 Python và 10/10 JavaScript đạt. Chưa smoke lỗi vượt ngưỡng qua giao diện.
- Lần chạy 03/11/2026: `python -B -m unittest discover -s tests` đạt 144/144; `node --test tests/draft-state.test.js tests/source-warnings.test.js tests/request-size.test.js tests/inbox-utils.test.js` đạt 10/10. Có test lỗi rollback/restore, từ chối khi không thể sao lưu, snapshot duyệt, lưu không thay đổi không hủy duyệt, sao chép bài cũ, URL, số liệu `null`/`0`, HTTP/CSRF và chia đoạn 9 → 10, giữ nguồn, từ chối câu quá dài.
- Giới hạn bản tin trên kho giả: tạo 10 mục thành công, 11 mục bị từ chối; thêm nguồn tới 20 URL khác nhau thành công, URL thứ 21 bị từ chối và không thay đổi bản tin. URL đã có ở mục khác được tính chung; mục đạt 3 nguồn nhưng nguồn thứ tư bị từ chối. Đối chiếu bản lưu sau mở lại kho. Đây là test service, chưa xác minh toàn bộ thao tác biên ở giao diện.
- Khi tạo bản tin, danh sách ID được chụp một lần trước khi tải trạng thái và chọn nguồn; chỉ xóa các lựa chọn thuộc lượt tạo thành công. Hộp tin cũng được đặt `inert` trong lúc thao tác bản tin đang chờ. Test JS kiểm tra helper khôi phục trạng thái các vùng khi lỗi. Smoke Edge trên kho tạm với service tạo chậm 35 giây: chọn tin B, thử nhấn chọn tin A trong lúc chờ; Hộp tin không xuất hiện trong cây tương tác, sau đó bản tin tạo thành công chỉ có tin B. Chưa thử mọi đường lỗi hoặc thao tác bàn phím trong lúc chờ.
- Sao chép đoạn đa kênh gọi lại export hợp lệ ngay trước khi copy và so sánh ID bản duyệt cùng văn bản đã hiển thị; thay đổi chưa lưu chặn copy. Test JS kiểm tra nhận cùng bản, từ chối ID khác hoặc nội dung khác; test backend kiểm tra ID trả về. Smoke hai tab trình duyệt trong ứng dụng trên kho giả: tab một mở bản Threads đã duyệt; tab hai sửa và lưu tiêu đề bản tin, khiến duyệt bị hủy; bấm copy tại tab một hiện lỗi “Chỉ xuất được phiên bản đã duyệt.” Chưa kiểm tra trường hợp duyệt lại hoặc clipboard thật sau thay đổi; trạng thái vẫn có thể đổi sau khi phản hồi export được trả về.
- Smoke bản X hợp lệ trên kho giả sau khi bổ sung bước kiểm tra lại: nút copy báo đã sao chép. Thử dán vào trường văn bản của cùng kho thử, công cụ trình duyệt báo clipboard ảo không có dữ liệu; chưa chứng minh chuỗi thực tế trong clipboard hay nhánh fallback khi quyền bị từ chối.
- Nhật ký đăng: test hủy lần lượt hai đoạn, kiểm tra tiến độ 1/2 và 0/2, khóa và lịch sử còn nguyên, đọc lại trạng thái cũ sau khởi động và ghi lại URL đã giải phóng. Test riêng xác nhận sau khi ghi một phần, thay đổi bản tin và policy vẫn giữ bản duyệt lịch sử để ghi tiếp, trong khi xuất theo policy hiện hành bị chặn. Dữ liệu giả; chưa kiểm tra đăng thật.
- Smoke trình duyệt trong ứng dụng trên hai kho thử tạo bằng service: phiên bản X hai đoạn có một ghi nhận hiển thị 1/2; kho đã hủy ghi nhận hiển thị 0/2, nhãn đã khóa, trường nội dung và nút lưu bị vô hiệu, có mục lịch sử đính chính. Sau tải lại trang và mở lại bản tin, danh sách vẫn hiển thị 0/2. Đây là kiểm tra hiển thị từ dữ liệu chuẩn bị sẵn, chưa thao tác hủy hoặc ghi lại URL qua giao diện và chưa thử thay policy qua giao diện.
- Kiểm tra thủ công trên ứng dụng qua trình duyệt trong máy, với kho fixture nằm tại thư mục tạm tách khỏi kho vận hành: chọn ba tin, tạo bản tin, lưu và xác nhận một mục, tạo và duyệt một phiên bản X, ghi nhận URL X giả, khởi động lại, và tạo bản sao từ một bài cũ trống. Không có bài đăng thật.
- Fixture `tests/fixtures/legacy-v3.sql` và expected JSON được tạo từ mã commit `a180354` bằng dữ liệu giả: có bài draft/approved/published, history, metrics và nguồn tùy chỉnh. Test migration đối chiếu nguyên hàng cũ, hash trong hàng draft và nội dung xuất, đồng thời kiểm tra bản backup schema 3.
- Schema 1 và 2 được kiểm tra bằng fixture **mô phỏng** từ schema 3 đã bỏ các bảng về sau; đây không phải snapshot từ bản phát hành lịch sử. Có kiểm thử hủy migration nếu một kết nối khác ghi trong lúc sao lưu.
- Restore: test giả lập lỗi sau khi đã ghi một phần DB đích; tệp dở và thư mục rỗng được dọn, sau đó khôi phục lại vào cùng tên thư mục thành công. Nếu xuất hiện một tệp khác trong thư mục, test xác nhận tệp đó được giữ lại và lỗi ghi chú rằng không dọn được thư mục. Test dùng exception có kiểm soát, chưa mô phỏng mất điện hoặc tiến trình bị buộc kết thúc.
- Restore trên SQLite WAL dùng một transaction đọc cho kiểm tra và sao chép. Test xen kẽ cho kết nối khác đổi nội dung và schema từ 4 thành 99 sau khi kiểm tra nguồn: bản khôi phục vẫn chứa nội dung và version 4 của snapshot đã kiểm tra. Đây là test trên kho giả, không chứng minh mọi lỗi hệ thống tập tin hay trên kho vận hành.
- Bộ đếm X được đối chiếu với 24 trường hợp từ bộ [twitter-text conformance](https://github.com/twitter/twitter-text/blob/30e2430d90cff3b46393ea54caf511441983c260/conformance/validate.yml), gồm URL, chuẩn hóa, ký tự CJK, emoji ghép và ký tự không hợp lệ; nguồn, hash và giấy phép ở `tests/fixtures/TWITTER-TEXT-README.md`. Bộ fixture không chứng minh tính đúng với mọi emoji mới.
- Đối chiếu 7 chuỗi với `twitter-text` JavaScript 3.1.0 và `twemoji-parser` 11.0.2 cài ở thư mục tạm: bộ đó và extractor gốc của thư viện Python trả 9 cho 🫱🏽‍🫲🏻 và 5 cho ❤️‍🔥. Bộ đếm X đã được cập nhật bằng [emoji-test Unicode 15.1](https://unicode.org/Public/emoji/15.1/emoji-test.txt), SHA-256 `d876ee249aa28eaa76cfa6dfaa702847a8d13b062aa488d465d0395ee8137ed9`, để trả 2 cho các chuỗi này theo quy tắc chung trong [tài liệu X](https://docs.x.com/fundamentals/counting-characters); có test biên 280/282 và 24 fixture cũ. Chưa kiểm tra được hành vi ứng dụng X thực tế, emoji sau 15.1 hoặc mọi chuỗi không RGI. Giấy phép dữ liệu nằm tại `newsroom/data/UNICODE-LICENSE.txt`.
- [Tài liệu X](https://docs.x.com/fundamentals/counting-characters) mô tả trọng số và rút gọn URL; [Meta](https://about.fb.com/news/2025/09/attach-text-threads-posts-share-longer-perspectives/) mô tả bài Threads 500 ký tự và tính năng đính kèm văn bản dài. Ứng dụng này chỉ hỗ trợ văn bản chính, chưa hỗ trợ tính năng đính kèm; chưa tìm được đặc tả đủ chi tiết để xác minh cách đếm mọi emoji trên Threads.
- Đối chiếu ngày 03/11/2026 với [hướng dẫn liên kết của X](https://help.x.com/en/using-twitter/how-to-tweet-a-link.html): URL được tính 23 ký tự trong ô soạn trên web. Test bổ sung kiểm tra URL ngắn và dài đều tính 23, chuỗi 280 được nhận và 281 bị chặn. Test chỉ bao phủ hai URL mẫu, không chứng minh mọi mẫu URL hay giao diện X thực tế.
- Bộ đếm Threads hiện dùng danh sách emoji cũ: ví dụ U+1FAE8 cho kết quả 1, trong khi biểu diễn UTF-8 chiếm 4 byte. Điều này chứng minh phép ước lượng không phải giới hạn trên của số byte; chưa có bằng chứng rằng Threads thực tế đếm trường hợp này theo byte hay theo quy tắc nào khác.
- HTTP test gửi lần lượt high surrogate và low surrogate đơn lẻ tới mỗi phiên bản Facebook, Threads và X: trả 400 với thông báo phù hợp, revision và nội dung không đổi; emoji hợp lệ vẫn lưu được. Test này không kiểm chứng tất cả chuỗi Unicode trên các nền tảng.
- Trên Edge, tải `.txt` cho một đoạn X đã duyệt từ kho thử và đọc tệp UTF-8: nội dung và URL nguồn khớp đoạn hiển thị. Đây mới là một trường hợp một đoạn.
- Khi sửa tiêu đề chưa lưu rồi chuyển bản tin, Edge đã hiện hộp xác nhận bỏ thay đổi. Phiên điều khiển bị dừng tại hộp xác nhận nên chưa xác minh cả hai nhánh tiếp tục/hủy.
- Bổ sung nhắc kiểm tra nguồn thiếu/ngắn, ngày không rõ/tương lai/cũ hơn 7 ngày. Chạy `node --test tests/draft-state.test.js tests/source-warnings.test.js` đạt 3/3; test HTTP riêng xác nhận tệp JS được phục vụ và vẫn chặn traversal. Đây là nhắc biên tập, không phải kiểm chứng độ tin cậy. Chưa smoke giao diện sau thay đổi này.
- Trên kho thử, Hộp tin hiển thị số bản tin đã dùng; khi tạo bản tin mới có cảnh báo, chọn hủy giữ nguyên lựa chọn, chọn tiếp tục tạo được bản mới. Thêm một tin đã dùng vào bản tin đó cũng hiện xác nhận và lưu thành hai mục. Test backend đối chiếu số sử dụng sau tạo và bỏ mục; chưa thử cạnh tranh đồng thời giữa nhiều cửa sổ.
- Giới hạn request phía trình duyệt đếm byte UTF-8 sau khi đóng gói JSON và báo trước khi gửi nếu vượt 128.000 byte; test JS kiểm tra đúng ngưỡng, vượt một byte và Unicode. Server vẫn kiểm tra độc lập; chưa smoke trường hợp quá ngưỡng qua giao diện.
- Test gói tư liệu kiểm tra toàn bộ đầu ra đúng 65.536 byte và vượt 3 byte Unicode; trường hợp vượt nêu mục lớn và không cắt nội dung. Trên kho thử đã chọn tin, đổi nhóm và thấy số tin đã chọn đang ẩn; nút bỏ lựa chọn xóa cả tin ẩn. Bộ lọc tùy chọn hiện ô số ngày và báo lỗi khi nhập 0; test JS kiểm tra biên ngày, tin thiếu ngày, tương lai và số lựa chọn bị ẩn.
- Sửa bản sao khi mục/nguồn gốc đã bị bỏ: kiểm thử backend giữ đủ các đoạn, không tự gán nguồn khác, chặn lưu/duyệt cho tới khi đối chiếu; bản ghi cũ được giữ. Trên kho thử, sau khi bỏ mục bằng mã kiểm thử và tạo bản sao trên giao diện, nội dung vẫn hiện đầy đủ, cảnh báo xuất hiện và lưu khi chưa xác nhận bị chặn. Chưa kiểm tra mọi tổ hợp thay đổi nguồn trên giao diện.
- Sau khi bản tin gốc mất một mục, giao diện phiên bản X đã ghi nhận hiển thị lại đúng mục và URL nguồn từ snapshot đã duyệt; xem trước lịch sử khớp văn bản và số đếm lưu tại thời điểm duyệt. Test backend kiểm tra provenance/lựa chọn/checklist từ snapshot, chặn dựng lại preview của phiên bản đã khóa bằng bản tin hiện tại. Kho thử và URL giả, không đăng công khai.
- Smoke legacy trên kho thử: nhập URL giả của bài A rồi xác nhận bỏ phần chưa lưu để mở B; ô URL B rỗng. Ghi nhận URL giả cho A qua hộp xác nhận có tiêu đề, Page và URL; mở B thấy ô rỗng, quay A thấy đúng link đã lưu. Nhập URL giả vào B, chọn A rồi hủy cảnh báo: vẫn ở B và giữ nguyên URL đang nhập. Test service xác nhận URL rỗng, tên miền khác hoặc trang chủ Facebook bị từ chối và không đổi draft, lịch sử hay thống kê; chưa kiểm tra những lỗi này trên giao diện.
- Test trùng URL Facebook giữa legacy và biến thể: kiểm tra hai thứ tự ghi, hai bài legacy, alias `m.facebook.com` và tham số chia sẻ; chạy đồng thời hai giao dịch cho cùng URL thì một thành công và một conflict. Phạm vi nhận diện chỉ gồm các dạng URL Facebook mà validator đa kênh hiện hỗ trợ; legacy vẫn chấp nhận các dạng URL khác và chưa thể xác định trùng cho chúng.
- Thử giao diện trên bản tin minh họa hai mục: sửa đồng thời hai mục khiến lưu bị chặn để tránh mất nội dung; đưa mục thứ nhất về giá trị đã lưu thì lưu mục thứ hai thành công, nội dung thứ hai được giữ. Test JS kiểm tra trả lại giá trị gốc của text và checkbox. Hiện vẫn phải xử lý từng phần; chưa hỗ trợ lưu nhiều phần đang sửa cùng lúc. Đây là lượt thử từng bước, chưa tính là pilot hoàn chỉnh có đo thời gian.
- Lượt thử tiếp từ bản tin hai mục đã soạn sẵn: tạo, lưu và duyệt riêng Facebook, Threads và X; các xác nhận kiểm chứng được giả lập với dữ liệu `example.com`, không phải kiểm chứng nguồn thật. X có hai đoạn tiếng Việt/Anh; tệp UTF-8 tải từ giao diện có `1/2`, `2/2`, nội dung và nguồn khớp hai đoạn hiển thị. Đo từ lúc mở bản đang soạn tới lúc tải tệp: 127,3 giây, gồm thời gian điều khiển và chờ; không gồm tạo/chọn tin và soạn mục trước đó, nên không xem là thời gian hoàn chỉnh của pilot. Nhập đồng thời URL giả vào cả hai đoạn thì thao tác ghi nhận bị chặn, tránh ghi nhầm; hộp xác nhận cho đoạn đầu hiển thị đúng kênh, đích và URL nhưng phiên điều khiển bị gián đoạn trước khi xác minh kết quả, không kết luận đã ghi nhận.
- Test xen kẽ trên SQLite WAL: trong lúc xuất, một kết nối khác sửa bản tin và hủy duyệt; lần xuất đã bắt đầu trả snapshot đã duyệt nhất quán trước sửa, lần xuất tiếp theo bị từ chối. Trong lúc xem trước, một kết nối khác bỏ mục; preview vẫn đọc phiên bản và bản tin từ cùng snapshot trước thay đổi. Đây là test mức service, không chứng minh mọi tình huống race HTTP hoặc hành vi sao chép ở trình duyệt.
- Với đề xuất chia đoạn, test xen kẽ trên SQLite WAL bỏ một mục sau khi đọc phiên bản: kết quả chia và nguồn cùng thuộc snapshot trước sửa; sau đó lưu kết quả bằng revision cũ bị từ chối. Trước sửa test tái hiện lỗi do đọc danh sách mục sau thay đổi. Đây là test mức service, chưa kiểm tra cuộc đua bằng hai cửa sổ trình duyệt.
- Trong khi thao tác bản tin hoặc yêu cầu chia đoạn đang chờ, giao diện đặt vùng biên tập, danh sách và điều hướng vào trạng thái `inert`. Test JS kiểm tra helper khóa các vùng và khôi phục trạng thái trước đó kể cả khi yêu cầu lỗi. Smoke trình duyệt trong ứng dụng với kho giả và service cố ý chậm 25 giây: cây tương tác không còn các vùng đó trong lúc chờ, nhấn điều hướng không đổi màn hình; sau khi chia xong, nhấn bản tin khác hiện xác nhận bỏ thay đổi chưa lưu. Phiên điều khiển bị treo tại hộp xác nhận; chưa thử nhấn danh sách trong lúc chờ hay cả hai lựa chọn của hộp xác nhận.
- Nút mở bản tin cũng dùng cùng cơ chế khóa trong lúc chờ tải, tránh sửa bản đang hiện hoặc mở bản thứ ba trước khi phản hồi về. Test JS kiểm tra helper khóa tới khi promise hoàn tất; chưa thử request mở bản tin bị làm chậm trên trình duyệt.
- Test service xác nhận khi sửa bản tin gốc, checklist của biến thể chưa ghi nhận được bỏ ngay và bản đã ghi nhận giữ nguyên snapshot; khi đổi version policy hoặc renderer, không thể duyệt lại bằng checklist cũ. Smoke Edge với cùng kho demo qua server v1 rồi server v2: biến thể Facebook chưa ghi nhận hiển thị cảnh báo và bản lịch sử, không có nút copy/tải để đăng; nút xem bản đã duyệt báo cần duyệt lại. Lưu phiên bản bỏ năm xác nhận, sau đó đánh dấu lại, lưu và duyệt thành công theo v2. Chưa thử tình huống đổi policy của biến thể đã ghi nhận một phần qua giao diện.
- Checklist từng khẳng định: test service kiểm tra dữ liệu không hợp lệ, lưu/restart, bỏ xác nhận khi đổi nội dung/nguồn và từ chối duyệt mục chưa có bằng chứng/kiểm tra. Trên kho demo mới đã thêm một khẳng định, thấy xác nhận bị bỏ sau khi sửa nội dung rồi đánh dấu và lưu lại thành công. Sau đó dùng Edge tạo, lưu và duyệt thành công một biến thể Facebook từ mục này theo v1 và duyệt lại theo v2; checklist nguồn và quyền đều là xác nhận giả trên dữ liệu `example.com`. Chưa smoke checklist này với các kênh khác.
- Lượt kiểm tra trước: nút sao chép báo thành công nhưng công cụ không đọc được clipboard; kết quả đó không đủ để kết luận clipboard của người dùng bị lỗi. Lượt Edge và Notepad sau đó đã xác nhận dán một đoạn giả như ghi ở đầu mục này. Chưa kiểm tra đầy đủ bàn phím, ba pilot, mọi chính sách ký tự hoặc kho vận hành.
- Để chạy: `python -B -m unittest discover -s tests -v` và `node --test tests/draft-state.test.js tests/source-warnings.test.js tests/request-size.test.js tests/inbox-utils.test.js tests/correction-ui.test.js tests/legacy-save-ui.test.js`. Kết quả cụ thể cần ghi lại sau lần chạy cuối trước phát hành.

## Bản 0.3 — thêm nguồn theo dõi (16/10/2026)

- Baseline64/64 trước sửa. Thêm hồi quy nhập bài thủ công không tạo nguồn theo dõi/không đổi bản duyệt, chạy19/19 bài kiểm tra workflow trước triển khai. Viết hợp đồng tính năng mới trước module; quan sát lỗi chưa có chức năng, sau đó triển khai.
- Bộ cuối **88/88 đạt**, 11.480 giây; Python compileall và Node syntax check đạt. Không nới điều kiện duyệt bài cũ để làm test đạt.
- Nguồn mới: tự tìm RSS/Atom cùng miền hoặc URL feed trực tiếp; HTML thiếu thuộc tính được xử lý; tối đa3 ứng viên; web cần prefix rõ; chưa tìm feed không tự chuyển thành AI. Thêm nguồn không tạo article/draft, chỉ bật theo dõi; refresh đọc bằng transport ghim IP. Tắt nguồn ngừng lượt sau, không xóa tin. Restart giữ nguồn và bật/tắt.
- An toàn: kiểm tra URL/private DNS, SNI/địa chỉ kết nối, không đi qua proxy môi trường trong collector mới; redirect ngoài host bị chặn trước kết nối tiếp theo; redirect dấu `/` cùng đường dẫn cần robots lần nữa. 404 ứng viên có thể thử ứng viên kế tiếp; robots/403 dừng, không coi là thiếu tương tác. Không chấp nhận API tùy ý hoặc khóa bí mật trong URL.
- Giao dịch: trùng URL trang/feed/catalog sau canonical hóa, thêm đồng thời và kiểm tra lại dưới khóa; giới hạn20. HTTP cần session/CSRF/Origin/confirmed, khóa lượt thu thập được giải phóng cả khi lỗi, không nhận thêm nguồn lúc đang chạy thu thập.
- Fixture schema2 →3: backup `pre-v03` còn schema2/toàn vẹn; payload/hash/bản xuất đã duyệt giữ nguyên. Restore schema3 sang thư mục mới khôi phục cả nguồn và bản duyệt. Giữ kiểm tra schema1 cũ và toàn bộ quy trình biên tập/duyệt/xuất/đăng thủ công.
- Native + GUI, kho thử riêng ngoài OneDrive, cổng8879: thêm DEV Community từ trang chủ, phát hiện RSS, hiển thị đầu danh sách với **Bạn đã thêm**, reload giữ nguồn; nhập trùng báo lỗi; nhấn **Lấy tin mới** thêm12 tin. Không draft/job AI. Đã quan sát nhãn/form nhập bài thủ công và phạm vi web tự gợi ý `/news/`; console cuối không có lỗi/cảnh báo. [Ảnh bản thử](images/nguon-tin-v03.png).
- Native custom-source Crawl4AI worker: đọc TypeSafe Blog được3 bài, không cảnh báo. Không model. Hermes truyền snapshot/chặn chưa xác nhận được kiểm tra bằng fixture/mock, chưa có model thật.
- **Chưa dừng/mở lại hay nâng cấp DB chính của người dùng; chưa tự thêm DEV vào nguồn theo dõi chính.** Không đổi mục đã nhập thủ công, chưa kiểm chứng mọi website hoặc lịch chạy dài ngày. Không đăng nhập/tạo tài khoản, chi tiêu, Docker/WSL hay đăng bài.
- Giới hạn:20 nguồn tùy chỉnh, chưa sửa/xóa; liên miền cần dán feed trực tiếp như nguồn riêng, không hỗ trợ đường dẫn mã hóa/phần trăm/non-ASCII; nguồn có kiểm soát truy cập không được vượt chặn. AI vẫn là lane tùy chọn cần cấu hình và duyệt lượt riêng.

## Bản 0.1 — đã thực hiện trước nâng cấp

- Môi trường Windows hiện tại, Python 3.13.13.
- Thư mục ban đầu trống. Viết hợp đồng kiểm thử trước khi triển khai; lần đầu thất bại vì chưa có module. Sau triển khai ban đầu: 20 kiểm thử đạt.
- Bổ sung kiểm thử trước các sửa đổi về tin sửa từ nguồn, trùng tiêu đề khác ngày, dấu cần kiểm chứng, nguồn ghi chú thủ công và header bất thường.
- Bộ cuối: **30 kiểm thử đạt**, đã chạy lặp lại. Bao gồm RSS/Atom, Unicode/XML, chuẩn hóa URL, lọc trùng, cập nhật nguồn không đổi snapshot, kiểm tra duyệt, hủy duyệt, xung đột / lưu đồng thời, bài đã đăng bất biến, số liệu nhập tay, nguồn lỗi một phần, backup/restore, cookie/CSRF/Origin/Host và giới hạn request.
- Kiểm tra cú pháp JavaScript bằng Node.js: đạt. Node không phải yêu cầu để sử dụng ứng dụng.
- Đọc RSS thật: Google 20, Windows 10, Apple 20, Mozilla 20; tổng **70 tin**, 4/4 nguồn trả feed đọc được. Đọc lại không tạo thêm bản trùng. Số lượng là ảnh chụp thời điểm thử, không phải số tin luôn có.
- Trình duyệt trong ứng dụng: mở bản chính, xem 70 tin và 4 nguồn; mở demo riêng, tạo bản nháp, lấy gói tư liệu, nhập tiếng Việt, lưu, duyệt, xem bản xuất kèm nguồn, sửa và xác nhận hủy duyệt; thử chặn bài ngắn, sửa rồi lưu tiếp; khởi động lại và mở lại dữ liệu.
- Đã thử nút sao lưu từ giao diện demo. Bản chính cuối không có lỗi/cảnh báo console được công cụ trình duyệt ghi nhận. [Ảnh giao diện thực tế](images/ban-tin-local.jpg).

## Bản 0.2 — thu thập nhiều tầng

- Baseline trước thay đổi chức năng: 30/30 đạt. Sau bổ sung collector: 44/44; sau các kiểm tra an toàn/nâng cấp/cấu hình: 64/64 (gồm 2 kiểm tra tiến trình Windows thật). Chạy cuối ghi trong WORKLOG.
- Kiểm tra mới: nguồn mới mặc định tắt; bật cần xác nhận và ID trong danh mục; API mẫu chỉ nhận repo được chọn; URL/path/DNS riêng bị từ chối; robots từ chối/lỗi dừng an toàn; WAF/tường phí không chuyển sang AI; lỗi công cụ/mạng không bị coi là cần tương tác; worker timeout không được tự chạy lại; giao thức kết quả sai và exit code lỗi bị từ chối.
- Hàng đợi: một tác vụ hoạt động/nguồn, unknown không tự xếp lại; hết quota trả HTTP lỗi trước `started`; hủy unknown/khởi động lại vẫn tính lượt; đang chạy không hủy hoặc chạy hai lần. Kết quả model giả lập sai, quá lớn, khác miền hoặc một phần hợp lệ không được nhập một phần. Thu tư liệu không tạo/duyệt/đăng bản nháp.
- Migration: dựng DB đúng hình dạng v1 với bản đã duyệt, nâng lên v2, kiểm tra backup trước nâng cấp có schema1/toàn vẹn, bản xuất giữ nguyên. Lặp khởi tạo không sao lưu nâng cấp thêm lần nữa. Lỗi giữ tệp backup trên Windows được tái hiện bằng test rồi sửa đóng kết nối rõ ràng.
- Snapshot: cập nhật tin ứng viên giữ nguyên bản duyệt/hash nguồn cũ; lưu lại nguồn không đổi vẫn giữ duyệt; sửa ghi chú hủy duyệt và bỏ dấu vết collector của trích đoạn đã sửa.
- Native Windows: worker bị dừng thì JobObject dừng tiến trình con do chính test tạo; parent thoát thì watchdog kết thúc worker. Không dừng tiến trình người dùng hay trình duyệt cá nhân trong test này.
- Native public API/web, kho thử riêng ngoài OneDrive: GitHub Releases 10 tin, TypeSafe Blog 3, Anthropic News 3. Nhập lại cùng 16 kết quả: thêm 0, trùng 16. Không có bản nháp hoặc tác vụ AI phát sinh. Kho thử tạm đã được dọn sau kiểm tra.
- Native Crawl4AI: đọc index và HTML bài thật; có trích đoạn/hash, ngày không nhận diện được để unknown. Kết quả xác nhận khả năng đọc ở thời điểm thử, không kiểm chứng sự thật/pháp lý của bài.
- Native Browser Use: Chromium hồ sơ mới → quan sát 8 controls ở TypeSafe → click control 0 đã quan sát → capture HTML bài → kết thúc, 1 trang. **Không dùng model**, không đăng nhập, không gọi Hermes suy luận.
- Hermes v0.20.0 SDK ngoại tuyến: khóa giả và mạng bị khóa trong tiến trình probe; tạo agent thành công, schema chỉ có `news_browser`. Phát hiện SDK mặc định chuyển plugin thành tool-search bridge; đã tắt indirection đó riêng trong hồ sơ tạm và kiểm tra lại. Không thay đổi cấu hình Hermes cá nhân.
- SDK Hermes phát cảnh báo SQLite3.45.1 trong môi trường riêng của nó và tự dùng journal DELETE cho DB tạm; chưa nâng hoặc sửa môi trường Hermes. Đây là cảnh báo cần cân nhắc trước khi bật lane model, không phải lỗi DB chính Bàn tin.
- Giao diện bản thử cổng8879/dữ liệu riêng: danh mục 7 nguồn, thông báo thiếu kết nối model, nút AI bị khóa. Đã quan sát nguồn web bật; tắt TypeSafe bằng UI chuyển nguồn về tắt và tác vụ chờ thành đã đóng, 3 tin fixture vẫn giữ. Công cụ browser có timeout khi xử lý hộp xác nhận; sau kết nối lại quan sát được trạng thái. Không dùng timeout làm bằng chứng thành công trước khi quan sát lại. Lượt kiểm tra cuối không có console error.
- [Ảnh màn hình kiểm thử nguồn web/hàng đợi](images/nguon-tin-v02-viewport.jpg), dữ liệu minh họa, không phải nguồn/bài chính của người dùng.
- Cú pháp Python/JavaScript đã kiểm tra. Trình cài đã thực hiện các bước tương đương bằng lệnh: tạo venv riêng, pip install hai phiên bản ghim, tải Chromium thành công. Chưa bấm chạy toàn bộ `.cmd` từ Explorer hoặc xác nhận ánh xạ thư mục giữa Explorer/Codex.
- **Chưa khởi động lại/nâng cấp DB chính của người dùng trong lần này**. Người dùng cần lưu phần đang sửa, dừng cửa sổ cũ rồi mở lại để nạp xử lý v0.2; chỉ reload trang không đủ. Migration được kiểm tra trên fixture, không được ghi là đã áp dụng DB chính.

## Bổ sung ngày 04/11/2026 — hồi quy và giao diện fixture

- Trước thay đổi chức năng: `python -B -m unittest discover -s tests` đạt 163/163; `node --test tests/draft-state.test.js tests/source-warnings.test.js tests/request-size.test.js tests/inbox-utils.test.js tests/correction-ui.test.js` đạt 20/20. Các bài restore chạy trên thư mục tạm và fixture.
- Edge mở server fixture tạm có hai mục, phiên bản X hai đoạn và một liên kết giả đã ghi nhận bằng service. Trang hiển thị trạng thái 1/2, nguồn, liên kết và nút nhập số liệu/đính chính. Chưa kiểm thử luồng tạo dữ liệu từ đầu trong lượt này.
- Chọn nhập số liệu và gửi dãy `1,2,3,4,5,6,7,8` vào hộp đầu; công cụ điều khiển không tiếp tục được khi chuyển hộp. Không xác nhận lưu hay đính chính thành công; không xem lỗi điều khiển là lỗi ứng dụng. Chưa có đủ quan sát để quyết định thay hộp thoại bằng biểu mẫu. Server fixture đã dừng.
- Người dùng xác nhận chưa có dữ liệu SQLite cũ, nên không áp dụng bước thử migration/restore trên bản sao dữ liệu cũ trong đợt này. Không có kiểm thử dữ liệu vận hành.
- Sau lần thử hộp xác nhận trên trình duyệt tích hợp, mở bản tin trên thẻ mới của cùng server fixture: phiên bản X hiển thị trạng thái 2/2; đoạn 1 giữ `https://x.com/fixture/status/123456789` và đoạn 2 giữ `https://x.com/fixture/status/987654321`. Đoạn 1 được chuẩn bị bằng service; kết quả xác nhận đoạn 2 được quan sát sau lần thử, không xác định được thao tác xác nhận nào đã hoàn tất. Chưa kiểm tra restart server hoặc luồng nhập số liệu/đính chính thành công.
- Trên cùng fixture, tạo và lưu qua trình duyệt hai bản nháp Facebook và Threads với tên, nội dung khác nhau; chuyển Facebook → Threads → X và đọc lại: hai nội dung/nhãn giữ riêng, hai URL giả vẫn hiển thị ở đúng hai đoạn X. Chưa thử rời trang khi nội dung chưa lưu, duyệt hai bản nháp này hoặc restart server.
- Tiếp tục trên fixture đó: đánh dấu năm xác nhận giả, lưu và duyệt riêng Facebook và Threads qua giao diện. Xem trước mỗi kênh khớp nội dung xuất hiển thị và hai URL nguồn giả; Facebook hiển thị 107/12000 giới hạn nội bộ, Threads 106/500 ước lượng. Đây là dữ liệu và xác nhận minh họa, không kiểm chứng nguồn thật, clipboard, tệp tải về hay tài khoản mạng xã hội trong lượt này.
- Sau đó tải `.txt` hai bản Facebook/Threads từ trình duyệt tích hợp: đọc tệp bằng UTF-8 thấy đúng nội dung từng kênh, một dòng trống trước danh sách hai URL nguồn như nội dung xuất. Hai tệp thử đã được dọn. Chưa kiểm tra clipboard trong lượt này hoặc tính đúng của bộ đếm trên nền tảng thật.
- Chạy lại hồi quy không thay đổi mã: 163/163 Python và 20/20 JavaScript đạt. Không có bài đăng thật hoặc kiểm tra tài khoản nền tảng.
- Chuẩn bị cải tiến nhập số liệu: bổ sung test tách giá trị theo từng trường, số 0, chưa biết, sai định dạng và khác số trường; test mới thất bại trước khi thêm hàm. Sau khi tách hàm dùng chung, 163/163 Python và 21/21 JavaScript đạt, gồm test handler giữ retry/idempotency. Giao diện prompt hiện chưa thay đổi; chưa smoke thay đổi trên trình duyệt.
- Kiểm tra restart riêng: dựng fixture trong thư mục tạm có hai mục, X hai đoạn và một URL giả được ghi nhận bằng service; mở giao diện và thấy trạng thái 1/2. Dừng tiến trình server, khởi động lại với cùng thư mục, tải lại và mở bản tin: vẫn thấy 1/2, URL giả ở đoạn 1, đoạn 2 chưa ghi nhận và nội dung/nguồn hai đoạn. Không kiểm tra mất điện, dữ liệu vận hành, nhập số liệu hay đính chính trong lượt này; server thử đã dừng.

## Không được suy ra từ kết quả trên

- Không có bài nào được gửi tới Facebook, không thử tài khoản, điều kiện kiếm tiền hoặc doanh thu.
- Không đăng nhập hay gửi yêu cầu đến ChatGPT; việc nhận bản nháp từ Plus là thao tác người dùng sẽ làm.
- Nút sao chép có báo thành công trong trình duyệt, nhưng công cụ kiểm tra clipboard của trình duyệt trong ứng dụng trả chuỗi rỗng. Chưa xác nhận được thao tác dán sang ứng dụng khác / clipboard Windows. Đã cung cấp Ctrl+A/Ctrl+C và tải tệp `.txt` dự phòng; cần người dùng thử dán thực tế.
- Kiểm tra nguồn xác nhận RSS/API/web đọc được tại thời điểm thử, không xác minh từng thông tin, giấy phép nội dung hoặc tính khả dụng sản phẩm ở Việt Nam.
- Không có khóa model thật, không chạy suy luận Hermes, không kiểm thử hóa đơn/hạn mức model, chất lượng lựa chọn controls, prompt-injection với model thật hay luồng agent end-to-end. Không coi Browser Use transport hoặc SDK init ngoại tuyến là bằng chứng lane AI đã hoạt động.
- Chưa đo tài nguyên dài ngày, hoàn thành pilot, thử mọi trang, tab popup hay thay đổi giao diện nguồn trong tương lai. Bộ giới hạn không phải sandbox OS hoặc bảo đảm bảo mật tuyệt đối.
- Không phải kiểm thử triển khai công khai, an ninh nhiều người dùng, ổ đĩa hỏng, màn hình nhỏ hoặc pilot 7/30 ngày.

## Tự chạy lại

Trong thư mục mã nguồn:

```powershell
python -m unittest discover -s tests -v
python -m compileall -q newsroom tests
```

Kiểm tra mạng chủ động, đọc RSS/API/web đang bật và lưu vào bản chính (không tự chạy hàng đợi model):

```powershell
python -m newsroom --collect
```

Để thử bằng mắt mà không làm lẫn tin thật: mở `MO-BAN-MINH-HOA.cmd`. Mọi ví dụ trong demo có nhãn minh họa; không dùng để xuất bản.


### 04/11/2026 — Thông báo lỗi duyệt cố định (APR-01 / QA-02)

- Test handler thực thi app.js với DOM/API giả: lỗi duyệt chỉ rõ mục được giữ trong vùng phiên bản có role alert; nội dung đang nhập và revision gửi đi được giữ, có thể thử lại. Test mới thất bại trước sửa vì chưa có alert.
- Hồi quy: 178/178 Python unittest discover và 34/34 Node test đạt. Đây là mô phỏng, chưa xác nhận hiển thị, trình đọc màn hình hoặc mất mạng trên trình duyệt thật.
- Trình duyệt tích hợp lần thử lại hết thời gian chờ tại Emulation.setFocusEmulationEnabled; QA-02 vẫn mở. Kết quả lưu không rõ sau mất mạng vẫn cần đối chiếu trước khi thử lại.


### 04/11/2026 — JSON lồng sâu qua HTTP (BASE-02)

- Trên server và kho tạm, gửi JSON lồng 20.000 cấp dưới MAX_BODY: trước sửa kết nối bị đóng do RecursionError; sau sửa trả 400 dạng JSON, không tạo bản tin, request trạng thái tiếp theo thành công. Độ sâu lỗi phụ thuộc Python/runtime.
- Test kiểm tra một đường POST và một payload; không chứng minh mọi schema hoặc mọi trường hợp lỗi của API.
- Hồi quy: python -B -m unittest discover -s tests đạt 179/179; bộ Node test của dự án đạt 34/34.

### 04/11/2026 — Mẫu đầu ra để người dùng xem (REL-01)

- Tạo ba bản tin bằng service trên kho tạm với dữ liệu, xác nhận và URL giả lập; lưu và duyệt từng phiên bản, rồi ghi nguyên các chuỗi từ export vào [mẫu đầu ra](MAU-DAU-RA-GIA-LAP-0.4.md): Facebook và Threads một đoạn, X hai đoạn.
- Đây là mẫu mới, không phải tệp của ba pilot đo thời gian trước; không chứng minh thao tác giao diện, nguồn thật hay bài đăng.
- Ngày 04/11/2026 người dùng phản hồi mẫu phù hợp với quy trình dự kiến; chưa đưa ra quyết định triển khai. Mẫu này không phải tệp gốc của các lượt pilot đo thời gian.

### 04/11/2026 — Rà hướng dẫn khi mất kết nối (DOC-01 / QA-02)

- Đối chiếu hướng dẫn xử lý sự cố với `session-recovery` trong `index.html` và `recoverSession` trong `app.js`: dòng xử lý mất kết nối được bổ sung bước giữ trang và sao chép nội dung trước khi tải lại, rồi dẫn tới hướng dẫn khôi phục phiên đã có.
- Chỉ sửa hướng dẫn; chưa kiểm chứng cơ chế khôi phục trên trình duyệt thật và không thay đổi kết luận QA-02.

### 04/11/2026 — Từ chối hằng số ngoài JSON (BASE-02)

- Test HTTP trên kho tạm gửi từng token `NaN`, `Infinity`, `-Infinity` trong mảng thuộc trường phụ: trước sửa cả ba đều trả 201 và tạo bản tin; sau sửa trả 400, không tạo bản tin. Chuỗi văn bản chứa các chữ này vẫn tạo bản tin hợp lệ.
- Test bổ sung `1e999` và `-1e999`: trước sửa parser chuyển thành vô cực và route tạo bản tin; sau sửa trả 400, không tạo bản tin. `1.25e2` vẫn được chấp nhận. Các test dùng một route, chưa bao phủ mọi tổ hợp schema.
- Sau sửa: 181/181 Python và 34/34 JavaScript đạt trên kho/DOM thử.

### 04/11/2026 — Quy trình service không kết nối mạng (SAFE-02)

- Test `test_multichannel_workflow_does_not_make_network_connections` dùng kho SQLite tạm mới, chặn `socket.create_connection` và `socket.socket.connect`, rồi nhập tin giả, tạo bản tin, soạn và xác nhận, tạo gói tư liệu, xem trước, duyệt, xuất và ghi nhận URL X giả. Nội dung export khớp preview và số ghi nhận là một.
- Đây là đường service được chọn trên kho thử, không phải kiểm thử toàn bộ ứng dụng, trình duyệt, tiến trình ngoài hoặc mọi cách kết nối mạng. Không xác nhận nguồn hay đăng bài trên nền tảng.
- Hồi quy sau khi thêm test: 182/182 Python và 34/34 JavaScript đạt.

### 04/11/2026 — Hợp đồng lưu phiên bản qua HTTP (BASE-02)

- Trên kho thử, `test_variant_save_contract_over_http` thực hiện lưu nội dung cùng checklist, xác nhận lại checklist, lưu không thay đổi, thử nguồn rỗng và nguồn không thuộc mục, rồi thử revision cũ. Kết quả lần lượt là reset checklist, lưu xác nhận, không tăng revision, HTTP 400 và HTTP 409; các lỗi không thay đổi phiên bản.
- Kiểm thử chọn một kênh và một mục; không bao phủ toàn bộ tổ hợp đầu vào, các đường race hoặc giao diện thật.
- Hồi quy sau khi thêm test: 183/183 Python và 34/34 JavaScript đạt.

### 04/11/2026 — Thử lại trình duyệt tích hợp (QA-02)

- Sau khi người dùng cho biết chưa khởi động lại Codex, kết nối trình duyệt tích hợp hoạt động trở lại. Đã chuyển từ Hộp tin sang Bản tin và mở bản tin #2 qua giao diện.
- Xác minh tiến trình cổng 18769 được khởi tạo từ `VariantTests.setUp()` với kho thử và URL giả. Trên kho này đã tạo phiên bản Facebook, lưu tên và nội dung giả, xác nhận và lưu năm mục checklist.
- Nút duyệt lần lượt báo thiếu tên/nội dung, thiếu checklist, rồi thiếu nội dung, ghi chú và xác nhận kiểm chứng của các mục. Nội dung giả vẫn hiển thị sau khi lưu và khi gặp các thông báo này. Không có bài đăng mạng xã hội.
- Đây là kiểm tra một nhánh chặn duyệt trên giao diện, chưa kiểm tra thông báo lỗi chi tiết từ server, khôi phục phiên sau khởi động lại, clipboard, bàn phím hoặc các tình huống kết quả ghi không rõ. QA-02 tiếp tục mở.

### 04/11/2026 — Bàn phím và cảnh báo chưa lưu (QA-02)

- Trên cùng server fixture cổng 18769, sửa nội dung phiên bản Facebook #2 mà chưa lưu rồi chọn bản tin #1: trình duyệt hiện hộp xác nhận “Bản tin có thay đổi chưa lưu. Bỏ thay đổi và mở bản khác?”. Công cụ bị gián đoạn tại hộp thoại; chưa xác minh được chọn hủy, nội dung sau hủy hay việc chuyển bản tin. Không coi đây là lỗi ứng dụng chỉ từ kết quả đó.
- Trên tab mới cùng fixture, chọn bản tin #1 rồi dùng phím xuống và Enter trên danh sách phiên bản: giao diện mở phiên bản X và hiển thị hai đoạn. Enter trên nút sao chép đoạn 2 cho thông báo đã sao chép; tuy nhiên API clipboard ảo trả chuỗi rỗng và thao tác dán của công cụ báo clipboard ảo không có dữ liệu. Chưa xác minh được nội dung clipboard trong lượt này hoặc kết luận nguyên nhân thuộc ứng dụng hay công cụ.
- Đây chỉ là hai thao tác bàn phím và một nhánh cảnh báo; chưa hoàn thành kiểm thử điều hướng bằng bàn phím, clipboard, rời trang hoặc khôi phục phiên. QA-02 tiếp tục mở.

### 04/11/2026 — Policy v4 và khôi phục phiên trên server mới (APR-01 / QA-02)

- Đối chiếu tiến trình fixture cổng 18769 khởi động lúc 00:58, trước lần sửa `social_formats.py` lúc 03:10 và `variants.py` lúc 03:17. Thực tế server cũ đã duyệt một mục giả còn dấu `[CHƯA XÁC MINH]`. Các lượt UI trên cổng này chỉ là bằng chứng cho mã server đã nạp lúc khởi động, không chứng minh policy v4 hay các sửa backend sau đó; file tĩnh có thể đã là bản mới.
- Khởi động tiến trình mới từ checkout hiện tại trên cổng 18771, dùng thư mục SQLite thử riêng, `--no-refresh`. Qua giao diện tạo nguồn và bản tin giả, lưu mục với dấu trong ghi chú, xác nhận mục và checklist, rồi thử duyệt. Ứng dụng giữ trạng thái bản nháp và nội dung, hiển thị lỗi cố định chỉ rõ ghi chú kiểm chứng của mục 1. Sau sửa ghi chú, lưu và xác nhận lại mục, đồng bộ bản tin, xác nhận lại checklist, bản giả được duyệt và xuất hiển thị URL nguồn giả. Chỉ thử một trường và một kênh trên giao diện.
- Trên server mới, sửa nội dung phiên bản mà chưa lưu, dừng tiến trình thử, nhấn lưu: nội dung còn trên trang và báo mất kết nối. Khởi động lại cùng thư mục, nhấn lưu lần nữa: hiện cảnh báo phiên thay đổi. Nút khôi phục báo thành công, giữ nội dung chưa lưu. Trước khi tự lưu, tab thứ hai vẫn hiển thị nội dung cũ; sau khi nhấn lưu trên tab đầu, tab thứ hai tải lại và thấy nội dung mới, checklist về 0 và trạng thái bản nháp.
- Trường hợp này xác minh một lần dừng trước request lưu, không mô phỏng phản hồi bị mất sau khi server đã ghi, kho bị thay thế cùng đường dẫn, hay mọi loại biểu mẫu. QA-02 vẫn mở. Không đăng bài hoặc dùng dữ liệu vận hành.
### 05/11/2026 — Tạo bản sao từ thẻ cũ (BASE-02 / VAR-03 / QA-02)

- Trình duyệt tích hợp, server và SQLite fixture riêng: mở bản tin revision 5 và phiên bản X đã duyệt ở thẻ thứ nhất; sửa và lưu tiêu đề ở thẻ thứ hai thành revision 6. Bấm Tạo bản sao ở thẻ thứ nhất, giao diện báo “Phiên bản đã thay đổi ở cửa sổ khác. Hãy giữ phần đang sửa và tải lại.”
- Lượt này chỉ quan sát thông báo cho một phiên bản X và một thay đổi tiêu đề; chưa đối chiếu dữ liệu sau thao tác, chưa thử mọi kênh hay các cuộc đua khác. QA-02 và BASE-02 tiếp tục mở. Kiểm tra cảnh báo rời trang và tải lại được để sau theo lựa chọn của người dùng.

### 05/11/2026 — Rà hướng dẫn gói tư liệu (DOC-01)

- Đối chiếu hướng dẫn với hành vi kiểm tra lại gói ở `newsroom/static/app.js` và bằng chứng hộp sao chép thủ công đã ghi trong nhật ký. Bổ sung cách thử sao chép lại, xử lý khi bản tin đã đổi và giới hạn của `Ctrl+C` trực tiếp trong ô.
- Chỉ cập nhật tài liệu, không thay đổi chức năng; chưa rà xong toàn bộ tài liệu theo trạng thái cuối và DOC-01 vẫn mở.

### 05/11/2026 — Gói tư liệu vượt giới hạn trên giao diện (NEWS-06 / QA-02)

- Trình duyệt tích hợp mở server và SQLite fixture riêng, bản tin ba mục được chuẩn bị bằng service với nội dung Unicode dài. Khi chọn **Sao chép gói tư liệu**, giao diện báo gói 74.774 byte vượt 64 KiB, liệt kê ba mục lớn và khuyên rút gọn hoặc chia bản tin; không hiển thị hộp sao chép thành công.
- Đây là một trường hợp vượt ngưỡng, không phải kiểm tra chính xác biên qua giao diện hoặc kiểm tra request POST quá ngưỡng. Bằng chứng test service cho biên 64 KiB và HTTP cho ngưỡng request được ghi riêng; NEWS-06 và QA-02 chưa được coi là hoàn tất toàn bộ.

### 05/11/2026 — Rà phạm vi kiến trúc (DOC-01)

- Đối chiếu mô tả phạm vi, luồng và danh sách bảng với `newsroom/migrations.py` và tài liệu API. Sửa phần còn mô tả một Page như phạm vi chung: phân biệt luồng bài cũ với bản tin đa kênh đang phát triển, bổ sung các bảng schema 4 và giới hạn kiểm tra revision của client cũ.
- Đây là rà soát tĩnh một phần tài liệu; chưa xác nhận toàn bộ tài liệu và hợp đồng, DOC-01 và BASE-02 tiếp tục mở.

### 05/11/2026 — Cảnh báo hash nguồn khi duyệt (SOURCE-02 / APR-01 / QA-02)

- Trên trình duyệt tích hợp và SQLite fixture riêng, chuẩn bị bản nháp X đã lưu checklist và sửa hash trích đoạn của nguồn được chọn thành giá trị giả không khớp. Bấm **Duyệt phiên bản**, giao diện hiển thị lỗi tại vùng phiên bản và thông báo: hash không khớp trích đoạn ở mục 1, nguồn 1; cần đối chiếu, bổ sung nguồn đúng và bỏ nguồn sai trước khi duyệt.
- Lượt này kiểm tra một nguồn và một phiên bản X; chưa thử sửa nguồn rồi duyệt lại qua giao diện, chưa đối chiếu trạng thái SQLite sau thao tác hoặc các kênh khác. Test service riêng đã kiểm tra bản nháp không được duyệt và trường hợp hash đúng; QA-02 vẫn mở.

### 05/11/2026 — Độc lập phiên bản đã duyệt (VAR-01)

- Thêm `test_editing_facebook_preserves_other_approved_variants_after_reopen`: tạo ba phiên bản đã duyệt trên SQLite giả, sửa nội dung Facebook, mở lại kho và so sánh toàn bộ phiên bản cùng bản xuất Threads và X với trước khi sửa. Facebook trở về nháp và tăng revision; hai bản còn lại không đổi.
- `python -m unittest discover -s tests -p test_variants.py`: 55/55 đạt. Đây là test service với một cách sửa nội dung, không thay thế QA giao diện hoặc chứng minh mọi tổ hợp thay đổi; FMT-01 và QA-02 vẫn mở.

### 05/11/2026 — Bản sao và revision cũ (VAR-02 / VAR-04)

- Test service trên SQLite giả tạo bản sao X từ bản đã chỉnh sửa, kiểm tra ID mới, nội dung, mục và nguồn. Bản sao chuyển lựa chọn nguồn mặc định thành danh sách tường minh; phép so sánh toàn bộ cấu trúc ban đầu đã được điều chỉnh theo hành vi đó. Lưu bản sao với revision hiện tại thành công; lượt lưu tiếp theo dùng revision cũ bị conflict. Mở lại kho xác nhận bản gốc và bản lưu thắng được giữ.
- `python -m unittest discover -s tests -p test_variants.py`: 56/56 đạt. Hai lượt lưu được thực hiện tuần tự để kiểm tra revision, không mô phỏng hai thao tác đồng thời hoặc qua hai thẻ trình duyệt; các gate liên quan vẫn mở.

### 05/11/2026 — Hai lượt lưu cạnh tranh (VAR-04 / APR-04)

- Test service dùng hai luồng và barrier trên SQLite giả, gửi hai nội dung khác nhau cho cùng phiên bản X và cùng revision. Kết quả có đúng một lượt lưu thành công, một lượt conflict; mở lại kho thấy đúng nội dung và revision của lượt thắng.
- `python -m unittest discover -s tests -p test_variants.py`: 57/57 đạt. Đây là một lượt cạnh tranh ở mức service, không bảo đảm cả hai thứ tự lập lịch, không thử giao diện hai thẻ hay mọi loại thay đổi; QA-02 và APR-04 vẫn mở.

### 05/11/2026 — Hồi quy sau bổ sung kiểm thử (QA-01)

- Trên commit `92f12d9`, `python -B -m unittest discover -s tests -q` đạt 216/216 và lệnh Node gồm sáu tệp trong README đạt 57/57, không bỏ qua test. Các kiểm thử dùng fixture và thư mục tạm.
- Đây là hồi quy tự động, không thay thế QA trình duyệt hoặc xác minh policy nền tảng. Cần chạy lại sau thay đổi chức năng và trước quyết định phát hành; QA-02, BASE-03 và REL-01 vẫn mở.

### 05/11/2026 — Hai thẻ sửa cùng phiên bản (VAR-04 / QA-02)

- Trình duyệt tích hợp mở cùng phiên bản X đã duyệt trên hai thẻ của server SQLite fixture. Nhập hai nội dung khác nhau; thẻ thứ hai lưu thành công, bản chuyển nháp và các xác nhận được bỏ. Thẻ thứ nhất thử lưu revision cũ thì báo phiên bản đã thay đổi ở cửa sổ khác; nội dung đang nhập vẫn hiện trong ô.
- Hai lượt được gửi lần lượt, không đồng thời; chưa đối chiếu SQLite sau thao tác hay thử các kênh khác. Kiểm thử service hai lượt cạnh tranh được ghi riêng ở trên; QA-02 và APR-04 vẫn mở.

### 05/11/2026 — Thử đối chiếu clipboard gói tư liệu (DIG-04 / QA-02)

- Trình duyệt tích hợp mở bản tin ba mục trên SQLite fixture riêng, bấm **Sao chép gói tư liệu** và giao diện báo đã sao chép. Công cụ điều khiển đọc clipboard của phiên trả chuỗi rỗng và không thể dán do clipboard ảo không có dữ liệu; chưa đối chiếu được nội dung gói.
- Kết quả này không đủ xác định clipboard ứng dụng lỗi hay nội dung đã sao chép chính xác. Chưa kiểm tra dán bằng người dùng hoặc trình duyệt khác trong lượt này; QA-02 vẫn mở.

### 05/11/2026 — Đối chiếu bảng API trong kế hoạch (BASE-02 / DOC-01)

- Đọc route trong `newsroom/server.py` và tài liệu API: đổi thứ tự dùng `item_ids` tại route lưu bản tin, không có route `/reorder`; gói tư liệu trả cả `text` và `bulletin_revision`. Đã cập nhật bảng dự kiến cũ trong kế hoạch để trỏ tới hợp đồng hiện tại.
- Rà soát tĩnh hai nhóm route, không chứng minh mọi trường hoặc tổ hợp lỗi; BASE-02 và DOC-01 vẫn mở. Không sửa chức năng.

