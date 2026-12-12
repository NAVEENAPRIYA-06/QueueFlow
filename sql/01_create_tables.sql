
USE QueueFlowDB;
GO

-- 1. Agent
CREATE TABLE Agent (
    AgentID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Status NVARCHAR(20) DEFAULT 'Offline',
    CONSTRAINT CK_Agent_Status
        CHECK (Status IN ('Available', 'Busy', 'Offline'))
);
GO

-- 2. Skill
CREATE TABLE Skill (
    SkillID INT IDENTITY(1,1) PRIMARY KEY,
    SkillName NVARCHAR(50),
    CONSTRAINT UQ_Skill_SkillName UNIQUE (SkillName)
);
GO

-- 3. AgentSkill
CREATE TABLE AgentSkill (
    AgentSkillID INT IDENTITY(1,1) PRIMARY KEY,
    AgentID INT,
    SkillID INT,
    ProficiencyLevel INT,
    CONSTRAINT FK_AgentSkill_Agent
        FOREIGN KEY (AgentID) REFERENCES Agent(AgentID),
    CONSTRAINT FK_AgentSkill_Skill
        FOREIGN KEY (SkillID) REFERENCES Skill(SkillID)
);
GO

-- 4. Customer
CREATE TABLE Customer (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Tier NVARCHAR(20) DEFAULT 'Standard'
);
GO

-- 5. Request
CREATE TABLE [Request] (
    RequestID BIGINT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    RequiredSkillID INT,
    Priority INT DEFAULT 0,
    Channel NVARCHAR(10),
    ReceivedAt DATETIME2(6),
    Status NVARCHAR(20) DEFAULT 'Queued',
    CONSTRAINT FK_Request_Customer
        FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    CONSTRAINT FK_Request_Skill
        FOREIGN KEY (RequiredSkillID) REFERENCES Skill(SkillID)
);
GO

CREATE INDEX IX_Request_RequiredSkill_Status
ON [Request] (RequiredSkillID, Status);
GO

-- 6. RoutingDecision
CREATE TABLE RoutingDecision (
    DecisionID BIGINT IDENTITY(1,1) PRIMARY KEY,
    RequestID BIGINT,
    AgentID INT,
    RoutedAt DATETIME2(6),
    WaitSeconds INT,
    CONSTRAINT FK_RoutingDecision_Request
        FOREIGN KEY (RequestID) REFERENCES [Request](RequestID),
    CONSTRAINT FK_RoutingDecision_Agent
        FOREIGN KEY (AgentID) REFERENCES Agent(AgentID)
);
GO
