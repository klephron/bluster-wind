import classNames from "classnames";
import blusterLogo from "@shared/assets/logo.svg";
import { RouteParams, RoutePaths } from "@shared/config";
import { Link, useNavigate } from "react-router-dom";
import { useProfileInfoStore } from "@entities/profile";
import Button from "@shared/ui/components/Button/Button";
import { observer } from "mobx-react-lite";

interface HeaderProps {
  className?: string;
}

type NavItem = {
  path: string;
  text: string;
};

const navItems: NavItem[] = [{ path: RoutePaths.feed, text: "Лента" }];

export const Header = observer(({ className }: HeaderProps) => {
  const { user, logout } = useProfileInfoStore();
  const navigate = useNavigate();
  const onLogout = () => {
    logout();
    navigate(RoutePaths.login);
  };

  return (
    <header className={classNames("w-full px-5 py-2 flex items-center justify-between shadow-md", className)}>
      <Link to={RoutePaths.feed}>
        <h1 className="basis-[100px] flex text-xl items-center gap-2">
          <img src={blusterLogo} alt="Bluster logo" width={24} />
        </h1>
      </Link>
      <nav>
        <ul className="flex items-center gap-2">
          {user?.username && <Link to={RoutePaths.user.replace(RouteParams.USERNAME, user.username)}>Профиль</Link>}
          {navItems.map(({ text, path }) => (
            <li key={path}>
              <Link to={path}>{text}</Link>
            </li>
          ))}
          <li>
            {user?.username ? (
              <Button theme="primary" onClick={onLogout}>
                Выйти
              </Button>
            ) : (
              <Link className="px-4 py-2 text-base2 bg-elements" to={RoutePaths.login}>
                Войти
              </Link>
            )}
          </li>
        </ul>
      </nav>
    </header>
  );
});
