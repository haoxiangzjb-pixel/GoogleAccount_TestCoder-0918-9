import React from 'react';

const ButtonComponent = ({ onClick, text, disabled = false }) => {
  return (
    <button onClick={onClick} disabled={disabled}>
      {text}
    </button>
  );
};

export default ButtonComponent;