<?php

namespace App\Notifications;

use App\Models\LeaveApplication;
use Illuminate\Bus\Queueable;
use Illuminate\Notifications\Notification;

class LeaveStatusChanged extends Notification
{
    use Queueable;

    public function __construct(private readonly LeaveApplication $application, private readonly string $status) {}

    public function via(object $notifiable): array
    {
        return ['database'];
    }

    public function toArray(object $notifiable): array
    {
        return [
            'title' => 'Leave application '.$this->status,
            'message' => "Your {$this->application->leaveType?->name} request from {$this->application->start_date->toDateString()} has been {$this->status}.",
            'type' => 'leave',
            'leave_application_id' => $this->application->id,
            'url' => '/leave',
        ];
    }
}
