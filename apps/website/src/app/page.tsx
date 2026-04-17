import { Button, Checkbox, OrgUi, Switch } from '@damingerdai/ui';
import { ArrowUpIcon } from 'lucide-react';

export default function Index() {
  /*
   * Replace the elements below with your own.
   *
   * Note: The corresponding styles are in the ./index.none file.
   */
  return (
    <div className="flex flex-col gap-1">
      <h1 className="text-3xl font-bold underline">Hello World</h1>
      <div className='flex gap-2'>
        <Button>Hello World</Button>
        <Button variant="outline">Button</Button>
        <Button variant="outline" size="icon" aria-label="Submit">
          <ArrowUpIcon />
        </Button>
        <Checkbox />
        <Switch />
      </div>
      <OrgUi />
    </div>
  );
}
