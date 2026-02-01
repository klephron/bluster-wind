package com.bluster.poll.controller.model;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import lombok.*;

import java.time.OffsetDateTime;

import static com.bluster.poll.controller.model.SummaryDTO.*;

@ToString
@EqualsAndHashCode
@Builder
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("Summary")
@JsonPropertyOrder({
    TEXT_PROPERTY, CREATED_DATE_PROPERTY
})
public class SummaryDTO {

    public static final String TEXT_PROPERTY = "text";
    private String text;

    public static final String CREATED_DATE_PROPERTY = "createdDate";
    private OffsetDateTime createdDate;

    @JsonProperty(CREATED_DATE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public OffsetDateTime getCreatedDate() {
        return createdDate;
    }

    @JsonProperty(CREATED_DATE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setCreatedDate(OffsetDateTime createdDate) {
        this.createdDate = createdDate;
    }

    @JsonProperty(TEXT_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public String getText() {
        return text;
    }

    @JsonProperty(TEXT_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setText(String text) {
        this.text = text;
    }
}
