import { DiscussionDTO } from "@shared/api/generatedApi";
import { api } from "@shared/api/initApi";
import { RouteParams, RoutePaths } from "@shared/config";
import Button from "@shared/ui/components/Button/Button";
import { ArrowDown, ArrowUp } from "@shared/ui/icons";
import { PostPreview } from "@widgets/PostPreview";
import classNames from "classnames";
import { useEffect, useState } from "react";
import { Link } from "react-router-dom";

interface UserDiscussionsProps {
  username?: string;
}

type Sorting = "byDate" | "byLikes";

export const UserDiscussions = ({ username }: UserDiscussionsProps) => {
  const [sorting, setSorting] = useState<Sorting>();
  const [discussions, setDiscussions] = useState<DiscussionDTO[]>([
    {
      discussionId: 1,
      title: "А белый лебедь на прудууууу",
      text: "Lorem ipsum dolor sit amet consectetur, adipisicing elit. Eveniet sapiente illo laudantium voluptatem quos ullam perferendis accusantium tenetur quibusdam, sit eos fuga ab ratione quo soluta quae deserunt tempore maxime.",
      createdDate: "12.10.2023",
      countLikes: 1,
      comments: [],
      watchCount: 5,
    },
    {
      discussionId: 2,
      title: "Лялялялля",
      text: "Lorem ipsum dolor sit amet consectetur, adipisicing elit. Eveniet sapiente illo laudantium voluptatem quos ullam perferendis accusantium tenetur quibusdam, sit eos fuga ab ratione quo soluta quae deserunt tempore maxime.",
      createdDate: "15.10.2023",
      countLikes: 2,
      comments: [],
      watchCount: 5,
    },
    {
      discussionId: 3,
      title: "В пятницу чиллируем жоска",
      text: "Lorem ipsum dolor sit amet consectetur, adipisicing elit. Eveniet sapiente illo laudantium voluptatem quos ullam perferendis accusantium tenetur quibusdam, sit eos fuga ab ratione quo soluta quae deserunt tempore maxime.",
      createdDate: "18.08.2023",
      countLikes: 3,
      comments: [],
      watchCount: 5,
    },
  ]);

  const sortByLikes = () => setSorting("byLikes");

  useEffect(() => {
    const getDiscussions = async () => {
      const response = await api.getDiscussionsByUser(1, 1, 10);
      if (response.data.content) {
        setDiscussions(response.data.content);
      }
    };
    getDiscussions();
  }, []);

  return (
    <div>
      <p className="h1 text-left">Посты</p>
      <header className="flex gap-3 justify-between max-w-[335px]">
        <Button
          className={classNames(
            "!bg-[transparent] flex items-center !text-additional gap-1 text-[11px]",
            sorting === "byDate" && "text-elements",
          )}
        >
          по дате
          <ArrowDown />
          <ArrowUp />
        </Button>
        <Button
          className={classNames(
            "!bg-[transparent] flex items-center !text-additional gap-1 text-[11px]",
            sorting === "byLikes" && "text-elements",
          )}
          onClick={sortByLikes}
        >
          по популярности
          <ArrowDown />
          <ArrowUp className={classNames(sorting === "byLikes" && "fill-elements")} />
        </Button>
      </header>
      <ul className="flex flex-col gap-3 overflow-auto max-h-fit">
        {username &&
          discussions
            .sort((a, b) => {
              switch (sorting) {
                // TODO:
                // Cортировка по дате ожидается от сервера.
                case "byLikes":
                  return b.countLikes! - a.countLikes!;
                default:
                  return 0;
              }
            })
            .map(d => (
              <li key={String(d.discussionId)}>
                <Link to={RoutePaths.post.replace(RouteParams.POST_ID, String(d.discussionId))}>
                  <PostPreview post={d} username={username} avatarSource="goosh" />
                </Link>
              </li>
            ))}
      </ul>
    </div>
  );
};
