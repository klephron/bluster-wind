import { ArrowDown, ArrowUp, Expand, Comments, Views } from "@shared/ui/icons";
import { Card } from "@shared/ui/components/Card/Card";
import { DiscussionDTO } from "@shared/api/generatedApi";
import { HTMLAttributes } from "react";
import Avatar from "@shared/ui/components/Avatar/Avatar";

interface PostPreviewProps extends HTMLAttributes<HTMLDivElement> {
  post: DiscussionDTO;
  username: string;
  avatarSource: string;
}

export const PostPreview = (props: PostPreviewProps) => {
  const { post, username, avatarSource, onClick } = props;
  const { title, text, countLikes, comments, watchCount, createdDate } = post;

  // Используется article для улучшения семантики
  // Референс https://stackoverflow.com/questions/32657720/semantic-html-element-representing-an-ui-widget
  return (
    <Card onClick={onClick}>
      <article>
        <header className="flex gap-2 items-center justify-between">
          <div className="flex gap-2">
            <Avatar size="small" src={avatarSource} />
            <div className="flex gap-1 text-[11px] leading-normal">
              <p className=" text-base1">{username}</p>
              <time className="text-additional">{createdDate}</time>
            </div>
          </div>
          <Expand />
        </header>
        <h2>{title}</h2>
        <p className="leading-[18px] mb-3">{text}</p>
        <footer className="flex gap-[42px] text-[11px] text-additional">
          <div className="flex gap-2 items-center">
            <ArrowUp />
            <span>{countLikes}</span>
            <ArrowDown />
          </div>
          <div className="flex gap-1 items-center">
            <Comments />
            {comments?.length}
          </div>
          <div className="flex gap-1 items-center">
            <Views />
            {watchCount}
          </div>
        </footer>
      </article>
    </Card>
  );
};
