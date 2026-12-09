CREATE TABLE groups (
                        id         BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                        name       VARCHAR(100) NOT NULL,
                        created_by BIGINT       NOT NULL REFERENCES users(id),
                        created_at TIMESTAMPTZ  NOT NULL DEFAULT now()
);

CREATE TABLE group_members (
                               group_id  BIGINT      NOT NULL REFERENCES groups(id),
                               user_id   BIGINT      NOT NULL REFERENCES users(id),
                               role      VARCHAR(20) NOT NULL DEFAULT 'MEMBER'
                                   CHECK (role IN ('ADMIN', 'MEMBER')),
                               joined_at TIMESTAMPTZ NOT NULL DEFAULT now(),
                               PRIMARY KEY (group_id, user_id)
);