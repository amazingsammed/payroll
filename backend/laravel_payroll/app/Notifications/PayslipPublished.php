<?php

namespace App\Notifications;

use App\Models\Payslip;
use Illuminate\Bus\Queueable;
use Illuminate\Notifications\Notification;

class PayslipPublished extends Notification
{
    use Queueable;

    public function __construct(private readonly Payslip $payslip) {}

    public function via(object $notifiable): array
    {
        return ['database'];
    }

    public function toArray(object $notifiable): array
    {
        return [
            'title' => 'Payslip available',
            'message' => "Your payslip for {$this->payslip->period_code} is available. Net pay: GHS {$this->payslip->net_pay}.",
            'type' => 'payslip',
            'payslip_id' => $this->payslip->id,
            'url' => '/payslips/'.$this->payslip->id,
        ];
    }
}
