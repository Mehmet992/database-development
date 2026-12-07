# NovaStore E-Ticaret Veri Yönetim Sistemi (`NovaStoreDB`)

**Hazırlayan:** Mehmet Murt  
**DBMS:** Microsoft SQL Server 2022 (T-SQL)  
**İstemci:** DBeaver Community 26.3.0  

## Proje Hakkında

Bu projede NovaStore e-ticaret senaryosu için Microsoft SQL Server üzerinde 3. Normal Form (3NF) kurallarına uygun olarak tasarlanan `NovaStoreDB` ilişkisel veri tabanı yer almaktadır. Proje kapsamında 5 ilişkisel tablo (`Categories`, `Customers`, `Products`, `Orders`, `OrderDetails`), birincil/yabancı anahtar ve veri bütünlüğü kısıtları, örnek veri girişleri (DML), 6 adet analitik yönetim raporlama sorgusu (DQL), `vw_SiparisOzet` görünümü (`VIEW`) ve tam yedekleme (`BACKUP DATABASE`) adımları hazırlanmıştır.

## İlişkisel Veri Tabanı Diyagramı (ER Diagram)

![NovaStoreDB ER Diyagramı](MehmetMurt_NovaStore_Proje.png)

## Dosyalar

- `MehmetMurt_NovaStore_Proje.sql` — Veri tabanı ve tablo kurulumu (DDL), örnek veriler (DML), 6 analiz sorgusu (DQL), `vw_SiparisOzet` görünümü ve `BACKUP DATABASE` komutu.
- `MehmetMurt_NovaStore_Proje.docx` — Tüm SQL kodları, DBeaver çalışma çıktılarının ekran görüntüleri, ER diyagramı ve teknik açıklamaları içeren proje raporu.
- `MehmetMurt_NovaStore_Proje.png` — `NovaStoreDB` ilişkisel veri tabanı diyagramı.
