import React from 'react';
import { Heart, Home, LayoutGrid, Search, UserRound } from 'lucide-react';

interface MobileNavigationProps {
  activePage: string;
  onNavigate: (page: string) => void;
}

const destinations = [
  { page: 'home', label: 'الرئيسية', Icon: Home },
  { page: 'categories', label: 'الأقسام', Icon: LayoutGrid },
  { page: 'search', label: 'البحث', Icon: Search },
  { page: 'wishlist', label: 'المفضلة', Icon: Heart },
  { page: 'profile', label: 'حسابي', Icon: UserRound },
];

export const MobileNavigation: React.FC<MobileNavigationProps> = ({ activePage, onNavigate }) => (
  <nav className="ph-mobile-nav" aria-label="التنقل الرئيسي">
    {destinations.map(({ page, label, Icon }) => {
      const active = activePage === page || (page === 'search' && activePage === 'products');
      return (
        <button
          key={page}
          type="button"
          onClick={() => onNavigate(page)}
          className={`ph-mobile-nav__item${active ? ' is-active' : ''}`}
          aria-current={active ? 'page' : undefined}
        >
          <Icon aria-hidden="true" />
          <span>{label}</span>
        </button>
      );
    })}
  </nav>
);
