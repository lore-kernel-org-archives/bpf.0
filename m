Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420075;
	b=c7gnAcwxbz2NDfKMEieIvXjoTbduNKypSpdPFxm04R/ASj0K/6FOzXm5ObnCGpueepEX
	 YssVmgim7fCE+5x3cfjVNS0yYCAMaz3172do59GdkxLoaDLEF/BO0Psp0rs9QXe0bJb+p
	 4eQIQCDbBATxxIiFNWagwtbAcZHgLGbuMIe1UDIb9qd5vm6O29Lsg4dXv4BTacKd8Ne7C
	 TpQnSr2R7ecQixvIGRN4TTklLUYoai84xlFKq02OwIa4E+KcL2knt5+hMqjHmkhFnz5kd
	 Wzqx/3pMEn/s/ll3oh/naSldrO4EWj7iUqvDmIKWwmIzSqeqkCyjsvtnneY9278oIiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420075;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=bxrjebzGlZxpS8p2igaf4BPx2blHCHzfXBdOOzMKjFg=;
	b=c51RxAu5kORvWJsEArimTVK5pQ33y4vvz86JfXiyCq9DnbkfzvlSnXr9CJKpoK6Y2JXG
	 ShDKPJck63WmlEsM5N38zG96aEWhbYqC6tq3BtiClSrCXaTEVIxlxmW4QZuat+f0YnUrL
	 HubK5UZJy0zh9T9jpkJIibgh9tE2zY9W1GOultUdoXL5P01LgfnWMDM12vMqZi8mwV9Pn
	 T2iY/jjFYc0SDPc+sGNLpUazXtC8NNv19Y/NZGIoy9Tsr1C/eF50FH0bn03LQ7y52CUbY
	 YzuCZc5NcpTkXJCaHIbHTp/f/7xObImQWk0lg3pvst7kv9QDqILv6zgwcBfrwvew3aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=V9Ik4KKl;
	arc=none smtp.remote-ip=195.10.208.51
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org [195.10.208.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC112606A31D;
	Wed, 16 Dec 2026 11:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC112606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=V9Ik4KKl
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jqBLZ4BjCzH6;
	Wed, 16 Dec 2026 12:21:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797420070;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bxrjebzGlZxpS8p2igaf4BPx2blHCHzfXBdOOzMKjFg=;
	b=V9Ik4KKlrpM0PFeJCNAvRyDXN7c4KNasT8dQ1X9CHqgVA49ogqnZj5h56OtMI6cs2jCvL9
	f25BZw5Dy672aP1oZTzV5W2YsaHZKG0kcPJfH2vxBGdtvy5K/f/26ti6eUR/uufYLwr5Gb
	C06+Ggh4y1LaXWRVbeta9KFvIh/7ifqR2/exifDZLs2DU0xcMRmdgludM1vijl8bbFvOP5
	sSyP9VkpqswCF+Rs1WN49fSLBD4eHEbeeV82oU1rr133zOtZl1AFE2WcTL0J6d1nfY5NnN
	0AIUVX4N/4ZQV+dBovtzxJR7BpoX4xY53K9wLqYWBqCGnwPElM0mRC2jPwFwkQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
Message-ID: <2dcc0168-eb2c-4815-b826-659a8ab81064@mandelbit.com>
Date: Wed, 16 Dec 2026 12:21:05 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v9 1/6] igb: don't wait for RTNL when runtime
 suspending
To: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
Cc: "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Janis Edvarts Lacis <janislacis06@gmail.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 Kurt Kanzenbach <kurt@linutronix.de>,
 "Fijalkowski, Maciej" <maciej.fijalkowski@intel.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Joe Damato <joe@dama.to>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Sven Auhagen <sven.auhagen@voleatech.de>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "linux-pm@vger.kernel.org" <linux-pm@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "bpf@vger.kernel.org" <bpf@vger.kernel.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
References: <20261216102346.2580138-1-antonio@mandelbit.com>
 <20261216102346.2580138-2-antonio@mandelbit.com>
 <PH0PR11MB590273FE4A427DFF43378C63F05E2@PH0PR11MB5902.namprd11.prod.outlook.com>
Content-Language: en-US
From: Antonio Quartulli <antonio@mandelbit.com>
Organization: Mandelbit SRL
In-Reply-To: <PH0PR11MB590273FE4A427DFF43378C63F05E2@PH0PR11MB5902.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 4jqBLZ4BjCzH6

Hi,

On 16/12/2026 12:07, Jagielski, Jedrzej wrote:
> From: Antonio Quartulli <antonio@mandelbit.com>
> Sent: Wednesday, December 16, 2026 11:24 AM
> 
>> The PM core marks the device as suspending before calling
>> igb_runtime_suspend(), which takes RTNL. An RTNL holder that resumes the
>> device meanwhile, e.g. ethtool, igb_open() or igb_close(), waits for the
>> suspend to end, and the suspend waits for RTNL: both hang, with RTNL
>> taken.
>>
>> The suspend still needs RTNL, as it closes the interface and frees the
>> queues. When runtime suspending, only try to take it, and return -EBUSY
>> if it's taken, which keeps the device active. Retry from a work item:
>> once the failed suspend is over, an idle check schedules a new suspend
>> if the link is still down.
>>
>> Fixes: 9474933caf21 ("igb: close/suspend race in netif_device_detach")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
>> ---
>> v9: the retry work waits for the failed suspend and asks for an idle
>> check, instead of resuming the device, which could wake a device
>> suspended meanwhile (Sashiko)
>> v8: move the new work item to the bottom of struct igb_adapter (Sashiko)
>> v7: no changes
>> v6: new patch (Sashiko)
>>
>> drivers/net/ethernet/intel/igb/igb.h      |  2 ++
>> drivers/net/ethernet/intel/igb/igb_main.c | 28 ++++++++++++++++++++++-
>> 2 files changed, 29 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/net/ethernet/intel/igb/igb.h b/drivers/net/ethernet/intel/igb/igb.h
>> index 8c9b020..55c542f 100644
>> --- a/drivers/net/ethernet/intel/igb/igb.h
>> +++ b/drivers/net/ethernet/intel/igb/igb.h
>> @@ -676,6 +676,8 @@ struct igb_adapter {
>> 	struct vf_mac_filter *vf_mac_list;
>> 	/* lock for VF resources */
>> 	spinlock_t vfs_lock;
>> +
>> +	struct work_struct rpm_retry_task;
>> };
>>
>> /* flags controlling PTP/1588 function */
>> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
>> index d4a897a..40affe4 100644
>> --- a/drivers/net/ethernet/intel/igb/igb_main.c
>> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
>> @@ -119,6 +119,7 @@ static void igb_set_rx_mode(struct net_device *);
>> static void igb_update_phy_info(struct timer_list *);
>> static void igb_watchdog(struct timer_list *);
>> static void igb_watchdog_task(struct work_struct *);
>> +static void igb_rpm_retry_task(struct work_struct *);
>> static netdev_tx_t igb_xmit_frame(struct sk_buff *skb, struct net_device *);
>> static void igb_get_stats64(struct net_device *dev,
>> 			    struct rtnl_link_stats64 *stats);
>> @@ -3426,6 +3427,7 @@ static int igb_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
>>
>> 	INIT_WORK(&adapter->reset_task, igb_reset_task);
>> 	INIT_WORK(&adapter->watchdog_task, igb_watchdog_task);
>> +	INIT_WORK(&adapter->rpm_retry_task, igb_rpm_retry_task);
> 
> Looks like some kind of w/a, not a proper fix. We are covering the
> deadlock, not eliminating the cause of it. Probably would be better
> to have proper refactor of runtime_suspend implementation.
> 
> Adding dedicated workque for each possible deadlock case is not
> a direction we want to go i believe

I agree it can be overkill indeed.
I was still trying to keep the footprint low for a fix, but I am with 
you that this would require a proper larger refactoring..

> 
> Whats the motivation behind this patch? It was added to the series
> because Sashiko fired with a warning for this as a preexisting one.

Correct. Sashiko flagged it as preexisting (I think it's there since the 
10 yo commit 9474933caf21), but since patch 2/6 is adding yet another 
RTNL holder, I thought it would make sense to attempt fixing it, before 
risking to make it worse.

Also, I could reproduce this with ethtool running during a runtime 
suspend event, therefore it's not so theoretical (although we have lived 
with it for 10y).

What do you suggest? Should we drop this patch from the series and 
attempt fixing this specific issue separately later on in net-next with 
a proper refactoring?

Alternatively, I could rework patch 1 to make igb_runtime_suspend() 
return -EBUSY when RTNL is taken and let the core auto-reschedule 
another attempt.
We'd not be fixing the core issue yet, but at least the workaround is 
less invasive and we'd avoid the deadlock.

[and thanks for the review! ;)]

Regards,

> 
>>
>> 	/* Initialize link properties that are user-changeable */
>> 	adapter->fc_autoneg = true;
>> @@ -3889,6 +3891,7 @@ static void igb_remove(struct pci_dev *pdev)
>>
>> 	cancel_work_sync(&adapter->reset_task);
>> 	cancel_work_sync(&adapter->watchdog_task);
>> +	cancel_work_sync(&adapter->rpm_retry_task);
>>
>> #ifdef CONFIG_IGB_DCA
>> 	if (adapter->flags & IGB_FLAG_DCA_ENABLED) {
>> @@ -9501,7 +9504,18 @@ static int __igb_shutdown(struct pci_dev *pdev, bool *enable_wake,
>> 	u32 wufc = runtime ? E1000_WUFC_LNKC : adapter->wol;
>> 	bool wake;
>>
>> -	rtnl_lock();
>> +	/* The PM core marks the device as suspending before a runtime
>> +	 * suspend, and an RTNL holder resuming it meanwhile (e.g. ethtool)
>> +	 * waits for the suspend to end: waiting for RTNL here would deadlock.
>> +	 * Only try to take it: -EBUSY keeps the device active, and
>> +	 * igb_rpm_retry_task() retries through igb_runtime_idle().
>> +	 */
>> +	if (!runtime) {
>> +		rtnl_lock();
>> +	} else if (!rtnl_trylock()) {
>> +		schedule_work(&adapter->rpm_retry_task);
>> +		return -EBUSY;
>> +	}
>> 	netif_device_detach(netdev);
>>
>> 	if (netif_running(netdev))
>> @@ -9666,6 +9680,18 @@ static int igb_runtime_idle(struct device *dev)
>> 	return -EBUSY;
>> }
>>
>> +/* Once the failed suspend is over, igb_runtime_idle() schedules a new one if
>> + * the link is still down. A device suspended meanwhile is left alone.
>> + */
>> +static void igb_rpm_retry_task(struct work_struct *work)
>> +{
>> +	struct igb_adapter *adapter = container_of(work, struct igb_adapter,
>> +						   rpm_retry_task);
>> +
>> +	pm_runtime_barrier(&adapter->pdev->dev);
>> +	pm_request_idle(&adapter->pdev->dev);
>> +}
>> +
>> static int igb_runtime_suspend(struct device *dev)
>> {
>> 	return __igb_shutdown(to_pci_dev(dev), NULL, 1);
>> -- 
>> 2.56.1
> 

-- 
Antonio Quartulli

CEO and Co-Founder
Mandelbit Srl
https://www.mandelbit.com

