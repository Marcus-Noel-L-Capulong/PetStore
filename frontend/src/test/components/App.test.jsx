import { describe, it, expect } from 'vitest';
import { render, screen } from '@testing-library/react';
import App from '../../App';

describe('App', () => {
  it('renders the PetStore scaffold headline', () => {
    render(<App />);

    expect(screen.getByText('PetStore')).toBeInTheDocument();
    expect(
      screen.getByText(/Full-stack scaffold is ready with React, Tailwind, and MUI\./i)
    ).toBeInTheDocument();
  });
});