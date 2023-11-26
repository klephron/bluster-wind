package com.bluster.report.controller.model;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonTypeName;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;
import lombok.ToString;

import java.time.OffsetDateTime;

@ToString
@EqualsAndHashCode
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("Report")
public class ReportDTO {

    public static final String USER_ID_PROPERTY = "userId";
    private Long userId;

    public static final String DESCRIPTION_PROPERTY = "description";
    private String description;

    public static final String DATE_PROPERTY = "date";
    private OffsetDateTime date;

    public static final String IS_CONSIDERED_PROPERTY = "considered";
    private boolean considered;

    @JsonProperty(USER_ID_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "3")
    public Long getUserId() {
        return userId;
    }

    @JsonProperty(USER_ID_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setUserId(Long userId) {
        this.userId = userId;
    }

    @JsonProperty(DESCRIPTION_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "This discussion is absolutely spam, bla bla bla")
    public String getDescription() {
        return description;
    }

    @JsonProperty(DESCRIPTION_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setDescription(String description) {
        this.description = description;
    }

    @JsonProperty(DATE_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "2023-11-04T02:40:09.604740800+00:00")
    public OffsetDateTime getDate() {
        return date;
    }

    @JsonProperty(DATE_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setDate(OffsetDateTime date) {
        this.date = date;
    }

    @JsonProperty(IS_CONSIDERED_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "false")
    public boolean isConsidered() {
        return considered;
    }

    @JsonProperty(IS_CONSIDERED_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setConsidered(boolean considered) {
        this.considered = considered;
    }
}
