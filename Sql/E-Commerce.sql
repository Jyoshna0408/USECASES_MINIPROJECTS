create database ECommerce_db;
use ECommerce_db;

drop table if exists DeliveryLogs;
drop table if exists Shipments;
drop table if exists Partners;

-- Partners table
create table Partners (Partnerid INT PRIMARY KEY AUTO_INCREMENT, PartnerName VARCHAR(100),ContactEmail VARCHAR(100));

insert Partners (PartnerName, ContactEmail) values
('BlueDart Express', 'contact@bluedart.in'),
('Delhivery Logistics', 'support@delhivery.com'),
('DTDC Courier', 'helpdesk@dtdc.com'),
('Ecom Express Pvt Ltd', 'info@ecomexpress.in'),
('Shadowfax Technologies', 'care@shadowfax.in'),
('XpressBees Logistics', 'support@xpressbees.com'),
('India Post', 'customercare@indiapost.gov.in'),
('FedEx India', 'india@fedex.com'),
('DHL Supply Chain', 'service@dhl.com'),
('Amazon Transportation Services', 'ats-support@amazon.in');

select * from Partners;

-- Shipments table
CREATE TABLE Shipments ( ShipmentID INT PRIMARY KEY AUTO_INCREMENT, OrderDate DATE, DestinationCity VARCHAR(50), PromisedDate DATE);

insert into Shipments (OrderDate, DestinationCity, PromisedDate) values
(DATE_SUB(CURDATE(), INTERVAL 12 DAY), 'Hyderabad', DATE_SUB(CURDATE(), INTERVAL 5 DAY)),
(DATE_SUB(CURDATE(), INTERVAL 20 DAY), 'Bangalore', DATE_SUB(CURDATE(), INTERVAL 10 DAY)),
(DATE_SUB(CURDATE(), INTERVAL 8 DAY), 'Chennai', DATE_SUB(CURDATE(), INTERVAL 2 DAY)),
(DATE_SUB(CURDATE(), INTERVAL 3 DAY), 'Delhi', DATE_ADD(CURDATE(), INTERVAL 2 DAY)),
(DATE_SUB(CURDATE(), INTERVAL 25 DAY), 'Mumbai', DATE_SUB(CURDATE(), INTERVAL 7 DAY)),
(DATE_SUB(CURDATE(), INTERVAL 18 DAY), 'Hyderabad', DATE_SUB(CURDATE(), INTERVAL 6 DAY)),
(DATE_SUB(CURDATE(), INTERVAL 6 DAY), 'Hyderabad', DATE_ADD(CURDATE(), INTERVAL 1 DAY)),
(DATE_SUB(CURDATE(), INTERVAL 4 DAY), 'Hyderabad', DATE_ADD(CURDATE(), INTERVAL 3 DAY)),
(DATE_SUB(CURDATE(), INTERVAL 15 DAY), 'Pune', DATE_SUB(CURDATE(), INTERVAL 4 DAY)),
(DATE_SUB(CURDATE(), INTERVAL 2 DAY), 'Bangalore', DATE_ADD(CURDATE(), INTERVAL 4 DAY));

select * from Shipments;

-- DeliveryLogs Table
CREATE TABLE DeliveryLogs (LogID INT PRIMARY KEY AUTO_INCREMENT, ShipmentID INT, Partnerid INT, ActualDeliveryDate DATE, Status VARCHAR(20), 
    FOREIGN KEY (ShipmentID) REFERENCES Shipments(ShipmentID),
    FOREIGN KEY (Partnerid) REFERENCES Partners(Partnerid));

INSERT INTO DeliveryLogs (ShipmentID, Partnerid, ActualDeliveryDate, Status) VALUES
-- Delayed delievry
(1, 1, DATE_SUB(CURDATE(), INTERVAL 2 DAY), 'Delivered'),
-- On-time delivery
(2, 2, DATE_SUB(CURDATE(), INTERVAL 10 DAY), 'Delivered'),
-- delayed delivery
(3, 3, CURDATE(), 'Delivered'),
-- Not yet delivered - future but marked delivered early
(4, 4, DATE_ADD(CURDATE(), INTERVAL 1 DAY), 'Delivered'),
-- Returned delivery
(5, 2, DATE_SUB(CURDATE(), INTERVAL 5 DAY), 'Returned'),
-- Delayed delivery
(6, 1, DATE_SUB(CURDATE(), INTERVAL 3 DAY), 'Delivered'),
-- On-time
(7, 3, DATE_ADD(CURDATE(), INTERVAL 1 DAY), 'Delivered'),
(8, 4, DATE_ADD(CURDATE(), INTERVAL 2 DAY), 'Delivered'),
-- Lost in Transit
(9, 2, NULL, 'Lost'),
-- On-time delivery
(10, 1, DATE_ADD(CURDATE(), INTERVAL 2 DAY), 'Delivered');

SELECT * FROM DeliveryLogs;

-- 2. Find all shipments where ActualDeliveryDate > PromisedDate
SELECT s.ShipmentID, s.DestinationCity, s.PromisedDate, d.ActualDeliveryDate, p.PartnerName
FROM DeliveryLogs d
JOIN Shipments s ON d.ShipmentID = s.ShipmentID
JOIN Partners p ON d.PartnerID = p.PartnerID
WHERE d.ActualDeliveryDate IS NOT NULL and d.ActualDeliveryDate > s.PromisedDate;

-- 3. Ranking Performance
SELECT 
    p.PartnerName,
    COUNT(CASE WHEN d.Status = 'Delivered' THEN 1 END) AS SuccessfulDeliveries,
    COUNT(CASE WHEN d.Status = 'Returned' THEN 1 END) AS ReturnedDeliveries,
    SUM(CASE WHEN d.Status = 'Lost' THEN 1 ELSE 0 END) AS LostShipments 
FROM DeliveryLogs d
JOIN Partners p ON d.PartnerID = p.PartnerID
GROUP BY p.PartnerName
ORDER BY SuccessfulDeliveries DESC;

-- 4.most popular city in the last 30 days.
SELECT DestinationCity, COUNT(*) AS TotalOrders FROM Shipments
WHERE OrderDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
GROUP BY DestinationCity
ORDER BY TotalOrders DESC
LIMIT 1;

-- 5. Partner Scorecard
SELECT 
    p.PartnerName, COUNT(*) AS TotalShipments,
    -- Successful deliveries (Delivered & On-time)
    SUM(CASE 
        WHEN d.Status = 'Delivered' 
             AND d.ActualDeliveryDate <= s.PromisedDate 
        THEN 1 ELSE 0 
    END) AS SuccessfulDeliveries,
    -- Delayed deliveries
    SUM(CASE 
        WHEN d.ActualDeliveryDate > s.PromisedDate 
        THEN 1 ELSE 0 
    END) AS DelayedShipments,
    -- Success Rate
    ROUND(
        SUM(CASE 
            WHEN d.Status = 'Delivered' 
                 AND d.ActualDeliveryDate <= s.PromisedDate 
            THEN 1 ELSE 0 
        END) * 100 / COUNT(*), 2
    ) AS SuccessRate
FROM DeliveryLogs d
JOIN Partners p ON d.PartnerID = p.PartnerID JOIN Shipments s ON d.ShipmentID = s.ShipmentID
GROUP BY p.PartnerName ORDER BY SuccessRate DESC;
