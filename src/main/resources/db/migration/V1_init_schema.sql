-- linkvey schema
CREATE TABLE user
(
    user_id                    BIGINT PRIMARY KEY AUTO_INCREMENT,
    email                      VARCHAR(254) UNIQUE          NOT NULL,
    name                       VARCHAR(50)                  NOT NULL,
    phone_number               VARCHAR(20),
    marketing_sms_consent      BOOLEAN     DEFAULT FALSE    NOT NULL,
    marketing_sms_consented_at DATETIME,
    password_hash              VARCHAR(255),
    provider                   VARCHAR(20),
    provider_id                VARCHAR(255),
    status                     VARCHAR(20) DEFAULT 'ACTIVE' NOT NULL,
    created_at                 DATETIME                     NOT NULL,
    updated_at                 DATETIME                     NOT NULL,
    created_by                 VARCHAR(50) updated_by                 VARCHAR(50),

    CONSTRAINT uq_provider_provider_id
        UNIQUE (provider, provider_id)
);

CREATE TABLE workspace
(
    workspace_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name         VARCHAR(30) NOT NULL,
    created_at   DATETIME    NOT NULL,
    updated_at   DATETIME    NOT NULL,
    updated_by   VARCHAR(50),
    created_by   VARCHAR(50)
);


CREATE TABLE membership
(
    membership_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id       BIGINT      NOT NULL,
    workspace_id  BIGINT      NOT NULL,
    role          VARCHAR(20) NOT NULL,
    created_at    DATETIME    NOT NULL,
    updated_at    DATETIME    NOT NULL,
    created_by    VARCHAR(50),
    updated_by    VARCHAR(50),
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
    created_by   VARCHAR(50),
    updated_by   VARCHAR(50),
    CONSTRAINT fk_campaign_workspace FOREIGN KEY (workspace_id)
        REFERENCES workspace (workspace_id)
);

CREATE TABLE survey
(
    survey_id    BIGINT PRIMARY KEY AUTO_INCREMENT,
    campaign_id  BIGINT                      NOT NULL,
    title        VARCHAR(30)                 NOT NULL,
    description  VARCHAR(255),
    status       VARCHAR(15) DEFAULT 'DRAFT' NOT NULL,
    end_time     DATETIME,
    published_at DATETIME,
    created_at   DATETIME                    NOT NULL,
    updated_at   DATETIME                    NOT NULL,
    created_by   VARCHAR(50),
    updated_by   VARCHAR(50),
    CONSTRAINT fk_survey_campaign FOREIGN KEY (campaign_id)
        REFERENCES campaign (campaign_id)
);

CREATE TABLE question
(
    question_id   BIGINT PRIMARY KEY AUTO_INCREMENT,
    survey_id     BIGINT                NOT NULL,
    question_text VARCHAR(255)          NOT NULL,
    description   VARCHAR(255),
    type          VARCHAR(20)           NOT NULL,
    is_required   BOOLEAN DEFAULT FALSE NOT NULL,
    display_order INT                   NOT NULL,
    created_at    DATETIME              NOT NULL,
    updated_at    DATETIME              NOT NULL,
    created_by    VARCHAR(50),
    updated_by    VARCHAR(50),
    CONSTRAINT fk_question_survey FOREIGN KEY (survey_id)
        REFERENCES survey (survey_id),

    CONSTRAINT uq_survey_display_order UNIQUE KEY (survey_id, display_order)
);

CREATE TABLE question_option
(
    question_option_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    question_id        BIGINT       NOT NULL,
    option_text        VARCHAR(255) NOT NULL,
    display_order      INT          NOT NULL,
    created_at         DATETIME     NOT NULL,
    updated_at         DATETIME     NOT NULL,
    created_by         VARCHAR(50),
    updated_by         VARCHAR(50),
    CONSTRAINT fk_question_option_question FOREIGN KEY (question_id)
        REFERENCES question (question_id),

    CONSTRAINT uq_question_option_display_order UNIQUE KEY (question_id, display_order)
);

-- TBD
CREATE TABLE survey_link
(
    survey_link_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    survey_id      BIGINT      NOT NULL,
    link_code      VARCHAR(50) NOT NULL UNIQUE,
    name           VARCHAR(30) NOT NULL,
    created_at     DATETIME    NOT NULL,
    updated_at     DATETIME    NOT NULL,
    created_by     VARCHAR(50),
    updated_by     VARCHAR(50),

    CONSTRAINT fk_survey_link_survey FOREIGN KEY (survey_id)
        REFERENCES survey (survey_id)
);

CREATE TABLE response
(
    response_id       BIGINT PRIMARY KEY AUTO_INCREMENT,
    survey_id         BIGINT                      NOT NULL,
    survey_link_id    BIGINT                      NOT NULL,
    participant_token VARCHAR(50)                 NOT NULL,
    status            VARCHAR(15) DEFAULT 'DRAFT' NOT NULL,
    submitted_at      DATETIME,
    created_at        DATETIME                    NOT NULL,
    updated_at        DATETIME                    NOT NULL,
    CONSTRAINT fk_response_survey FOREIGN KEY (survey_id)
        REFERENCES survey (survey_id),
    CONSTRAINT fk_response_link FOREIGN KEY (survey_link_id)
        REFERENCES survey_link (survey_link_id),

    CONSTRAINT uq_response_participant_token UNIQUE KEY (survey_id, participant_token)
);

CREATE TABLE answer
(
    answer_id   BIGINT PRIMARY KEY AUTO_INCREMENT,
    question_id BIGINT   NOT NULL,
    response_id BIGINT   NOT NULL,
    answer_text TEXT,
    created_at  DATETIME NOT NULL,
    updated_at  DATETIME NOT NULL,
    CONSTRAINT fk_answer_question FOREIGN KEY (question_id)
        REFERENCES question (question_id),
    CONSTRAINT fk_answer_response FOREIGN KEY (response_id)
        REFERENCES response (response_id),
    CONSTRAINT uq_response_question
        UNIQUE (response_id, question_id)
);

CREATE TABLE answer_selection
(
    answer_selection_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    answer_id           BIGINT   NOT NULL,
    question_option_id  BIGINT   NOT NULL,
    created_at          DATETIME NOT NULL,
    CONSTRAINT fk_answer_selection_question_option FOREIGN KEY (question_option_id)
        REFERENCES question_option (question_option_id),
    CONSTRAINT fk_answer_selection_answer FOREIGN KEY (answer_id)
        REFERENCES answer (answer_id),

    CONSTRAINT uq_answer_question_option UNIQUE KEY (answer_id, question_option_id)
);


-- prize TBD
-- prize_result TBD