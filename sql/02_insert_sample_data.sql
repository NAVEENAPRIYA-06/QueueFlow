
USE QueueFlowDB;
GO

-- 1. Insert Agents
INSERT INTO Agent (FirstName, LastName, Status)
VALUES
('Arun', 'Kumar', 'Available'),
('Priya', 'Sharma', 'Available'),
('Rahul', 'Raj', 'Busy'),
('Divya', 'Suresh', 'Available'),
('Karthik', 'Ravi', 'Offline'),
('Meena', 'Devi', 'Available'),
('Vijay', 'Kumar', 'Busy'),
('Anitha', 'Ramesh', 'Available'),
('Santhosh', 'Mohan', 'Offline'),
('Kavya', 'Prakash', 'Available');
GO

-- 2. Insert Skills
INSERT INTO Skill (SkillName)
VALUES
('Billing'),
('Technical Support'),
('Account Management'),
('Sales'),
('Order Tracking'),
('Refunds'),
('Complaints'),
('Product Information'),
('Delivery Support'),
('Customer Verification');
GO

-- 3. Insert Agent Skills
INSERT INTO AgentSkill (AgentID, SkillID, ProficiencyLevel)
VALUES
(1, 1, 5),
(1, 2, 4),
(2, 3, 5),
(2, 4, 4),
(3, 1, 3),
(3, 5, 4),
(4, 2, 5),
(5, 6, 3),
(6, 7, 4),
(7, 8, 5);
GO

-- 4. Insert Customers
INSERT INTO Customer (FirstName, LastName, Tier)
VALUES
('Aarav', 'Sharma', 'Premium'),
('Ananya', 'Kumar', 'Standard'),
('Rohan', 'Patel', 'VIP'),
('Sneha', 'Ravi', 'Standard'),
('Aditya', 'Singh', 'Premium'),
('Ishita', 'Devi', 'Standard'),
('Vikram', 'Reddy', 'VIP'),
('Pooja', 'Mohan', 'Standard'),
('Rahul', 'Verma', 'Premium'),
('Kavitha', 'Raj', 'Standard');
GO

-- 5. Insert 10 Requests
INSERT INTO [Request]
    (CustomerID, RequiredSkillID, Priority, Channel, ReceivedAt, Status)
VALUES
(1, 1, 1, 'Call', GETDATE(), 'Queued'),
(2, 2, 0, 'Chat', GETDATE(), 'Queued'),
(3, 3, 2, 'Call', GETDATE(), 'Queued'),
(4, 4, 0, 'Chat', GETDATE(), 'Queued'),
(5, 5, 1, 'Call', GETDATE(), 'Queued'),
(6, 6, 0, 'Chat', GETDATE(), 'Queued'),
(7, 7, 3, 'Call', GETDATE(), 'Queued'),
(8, 8, 0, 'Chat', GETDATE(), 'Queued'),
(9, 9, 2, 'Call', GETDATE(), 'Queued'),
(10, 10, 1, 'Chat', GETDATE(), 'Queued');
GO

-- Add 190 additional Requests
;WITH Numbers AS (
    SELECT TOP (190)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects a
    CROSS JOIN sys.all_objects b
)
INSERT INTO [Request]
    (CustomerID, RequiredSkillID, Priority, Channel, ReceivedAt, Status)
SELECT
    ((n - 1) % 10) + 1,
    ((n - 1) % 10) + 1,
    n % 4,
    CASE WHEN n % 2 = 0 THEN 'Call' ELSE 'Chat' END,
    DATEADD(SECOND, -n, SYSDATETIME()),
    'Queued'
FROM Numbers;
GO

-- 6. Insert Routing Decisions
INSERT INTO RoutingDecision
    (RequestID, AgentID, RoutedAt, WaitSeconds)
VALUES
(1, 1, GETDATE(), 10),
(2, 2, GETDATE(), 15),
(3, 3, GETDATE(), 20),
(4, 4, GETDATE(), 12),
(5, 5, GETDATE(), 25),
(6, 6, GETDATE(), 18),
(7, 7, GETDATE(), 30),
(8, 8, GETDATE(), 14),
(9, 9, GETDATE(), 22),
(10, 10, GETDATE(), 16);
GO
