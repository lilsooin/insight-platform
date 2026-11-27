-- linkvey schema
CREATE TABLE user
(
    user_id                    BIGINT PRIMARY KEY AUTO_INCREMENT,
    email                      VARCHAR(100) UNIQUE          NOT NULL,
    name                       VARCHAR(50)                  NOT NULL,
    phone_number               VARCHAR(20),
    marketing_sms_consent      BOOLEAN     DEFAULT FALSE    NOT NULL,
    marketing_sms_consented_at DATETIME,
    password_hash              VARCHAR(255),
    provider_id                VARCHAR(100),
    status                     VARCHAR(20) DEFAULT 'ACTIVE' NOT NULL,
    created_at                 DATETIME                     NOT NULL,
    updated_at                 DATETIME                     NOT NULL,
    created_by                 VARCHAR(50)                  NOT NULL,
    updated_by                 VARCHAR(50)                  NOT NULL
);

CREATE TABLE workspace
(
    workspace_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name         VARCHAR(30),
    created_at   DATETIME    NOT NULL,
    updated_at   DATETIME    NOT NULL,
    created_by   VARCHAR(50) NOT NULL,
    updated_by   VARCHAR(50) NOT NULL
);


CREATE TABLE membership
(
    membership_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id       BIGINT      NOT NULL,
    workspace_id  BIGINT      NOT NULL,
    name          VARCHAR(30),
    created_at    DATETIME    NOT NULL,
    updated_at    DATETIME    NOT NULL,
    created_by    VARCHAR(50) NOT NULL,
    updated_by    VARCHAR(50) NOT NULL,
    CONSTRAINT fk_membership_user FOREIGN KEY (user_id)
        REFERENCES user (user_id),
    CONSTRAINT fk_membership_workspace FOREIGN KEY (workspace_id)
        REFERENCES workspace (workspace_id),
    UNIQUE KEY uq_user_workspace (user_id, workspace_id) -- 복합 UNIQUE 제약
);

CREATE TABLE campaign
(
    campaign_id  BIGINT PRIMARY KEY AUTO_INCREMENT,
    workspace_id BIGINT                       NOT NULL,
    name         VARCHAR(30)                  NOT NULL,
    description  VARCHAR(255),
    status       VARCHAR(15) DEFAULT 'ACTIVE' NOT NULL,
    created_at   DATETIME                     NOT NULL,
    updated_at   DATETIME                     NOT NULL,
    created_by   VARCHAR(50)                  NOT NULL,
    updated_by   VARCHAR(50)                  NOT NULL,
    CONSTRAINT fk_campaign_workspace FOREIGN KEY (workspace_id)
        REFERENCES workspace (workspace_id)

);

CREATE TABLE survey
(
    survey_id      BIGINT PRIMARY KEY AUTO_INCREMENT,
    campaign_id    BIGINT                      NOT NULL,
    title          VARCHAR(30)                 NOT NULL,
    description    VARCHAR(255),
    status         VARCHAR(15) DEFAULT 'DRAFT' NOT NULL,
    end_time       DATETIME,
    published_time DATETIME,
    created_at     DATETIME                    NOT NULL,
    updated_at     DATETIME                    NOT NULL,
    created_by     VARCHAR(50)                 NOT NULL,
    updated_by     VARCHAR(50)                 NOT NULL,
    CONSTRAINT fk_survey_campaign FOREIGN KEY (campaign_id)
        REFERENCES campaign (campaign_id)
);

CREATE TABLE question
(
    question_id   BIGINT PRIMARY KEY AUTO_INCREMENT,
    survey_id     BIGINT                NOT NULL,
    question_text VARCHAR(30)           NOT NULL,
    description   VARCHAR(255),
    type          VARCHAR(20),
    is_required   BOOLEAN DEFAULT FALSE NOT NULL,
    display_order INT                   NOT NULL,
    created_at    DATETIME              NOT NULL,
    updated_at    DATETIME              NOT NULL,
    created_by    VARCHAR(50)           NOT NULL,
    updated_by    VARCHAR(50)           NOT NULL,
    CONSTRAINT fk_question_survey FOREIGN KEY (survey_id)
        REFERENCES survey (survey_id),

    CONSTRAINT uq_survey_display_order UNIQUE KEY (survey_id, display_order)
);


