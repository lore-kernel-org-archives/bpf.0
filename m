Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.109
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376815;
	b=DLbhvmuf89ebDrY3cNrlSw06t2OXfWBVwhOdKimNU7Z4pG/uaqgEc8V7ERzD/th9Fucz
	 5RtVrxoltNkDPr43Ze4x+nLWdtOrw3cNiyQQwlArEps2d+/8r+XfTExyyELbf1L2zzog+
	 ti4wKFZNbHJbquSvQdLQ0UWt9ZLxNABN0yomzoboNz94MLp7FGinm/S9S7y/01eLhhOwU
	 Ax4whnfkYnbWBViDHgo/DDDWta9PzVxIdQesUGU3Ys8hnpBt9Zhatpqz9Qpou3sgBEill
	 4uAx2heALhB2hrgb7XLw2dgRqiXGCde+XBt4a+NEiBFwKC5YZ0TFUjGy9Dq0psDE0bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376815;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=O1spIKdghPYXgPJyMZmC9Nk6ACbmRM6zoeZWFWfel3U=;
	b=hq8bqLiWzvFO9L4/WUhzqlvXWyjuiz65q6vYHpxWCYNGjdO3E0js6dvTDI0OJBAJxMKi
	 LIEGB78JTdp0JxvWAnamsOJngF9B3T7ey9U2WNjm+F3a4KKnd+CnkLROe0steat9GP/M7
	 Scr9gQcWh/VbEIBlY7LeuVpgxjEYgV0XrEsmR7d9kagT+K82bZ/qLYZyapsyyZaWBhsCH
	 dzsqMJpMu9dsr/4ozyqXysVhT6goK+rT27R84RlEJdyuImuZ3TzTCQat2LPbSCi8G59Zf
	 MaFRZag0Yp3uW+ism9xZFQ+22n9b7zRrUSWHKRWVAlisFa/I/IokpGWhP3oMy7s9cYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BBqvI4eu;
	arc=none smtp.remote-ip=91.218.175.109
Received: from mta0.migadu.com (out-109.mta0.migadu.com [91.218.175.109])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A73BA606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 09:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A73BA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BBqvI4eu
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fwd95IOo1HJbNvHzeXPvPQh83lPsetY7tW4f9+jBZXE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796376812; v=1; x=1796981612;
 b=BBqvI4eu/CMCfLxtCWhxCP8sf08KLCH9I398fzhqBMOYUao+ulO387DHBIW6H0dixCySlkbl
 QqQkmtXrhK+GSs4CqcF6TQxCotvdJxh91+SzNkJ8bCOh08B7+YKe8tFTC64gXIY1BA+Bh48fBu+
 KZW4ORAuk4RVSX+/DMAr3Psw=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4e1b013c7c55a17f;
	Fri, 04 Dec 2026 09:33:32 +0000
X-Mizu-Trace-ID: 4e1b013c7c55a17f
X-Migadu-Flow: FLOW_OUT
Message-ID: <0bdd6d37-5c63-43c7-a6f4-9b31ea01eb1e@linux.dev>
Date: Fri, 4 Dec 2026 17:33:25 +0800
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
Cc: cui.tao@linux.dev, bpf@vger.kernel.org, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com
Subject: Re: [PATCH v15 1/4] blk-iocost: add BPF struct_ops cost model support
To: sashiko-reviews@lists.linux.dev
References: <20261203150338.2625598-1-cui.tao@linux.dev>
 <20261203150338.2625598-2-cui.tao@linux.dev>
 <sashiko-outbox-248144@kernel.org>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <sashiko-outbox-248144@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review, all confirmed.

在 2026/12/3 23:46, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 12 potential
> issues to consider:
> - [High] blk-iocost: ioc_bpf_reg() drops bdev before unlocking mutex and
>   unfreezing q
v16 will release rq_qos_mutex before the put, and drop the freeze from
.reg() entirely.

> - [High] blk-iocost: missing single-attach guard on ops->bdev causes
>   leak and UAF
v16 will reject a second attachment with -EINVAL when ops->bdev is
already set, same shape as the RFC v7 report.

> - [High] blk-iocost: ioc_rqos_done_bio() clamp breaks wraparound and
>   races with resets
v16 will revert ioc_rqos_done_bio() to the unconditional add.  The
premise does not hold: a payoff is recorded against vtime at commit
before it is paid into done_vtime, and every shift moves both counters
by the same delta.

> - [Medium] blk-iocost: iocg_model_switch_reset() collapses non-debtor
>   inuse via last_inuse
v16 will restore last_inuse only when abs_vdebt was non-zero.
> - [Medium] blk-iocost: ioc_cost_model_write() resets before freeze and
>   model update
will run the reset a second time after the freeze under ioc->lock.

> - [Medium] blk-iocost: unvalidated ops->name and ignored uops->bdev in
>   ioc_bpf_init_member()
The name will go through bpf_obj_name_cpy() with an empty string
rejected.  bdev is kernel-owned and the BPF side has no business
setting it, so clearing it there is deliberate; I can return 0 instead
and let the core reject a non-NULL value with -EINVAL if that is
cleaner.
> - [Medium] blk-iocost: kzalloc() failure in ioc_rqos_exit() skips BPF
>   link detach
I would rather keep this one: hitting the fallback needs a GFP_NOIO
failure and a link nobody closes, and by then the ioc is torn down and
only the bdev reference stays pinned until link close drops it through
the usual .unreg(). 

> - [Medium] blk-iocost: ioc_cost_model_prfill() still prints ctrl= for
>   BPF models
will print only "model=bpf name=<name>".

> - [Medium] blk-iocost: ioc_bpf_reg() freezes queue before waiter reset
>   and checks
will remove the freeze from .reg() entirely: rq_qos_mutex first,
and blk_iocost_init() brings its own freeze through rq_qos_add() and
blkcg_activate_policy() when needed.
> - [Low] blk-iocost: commit message inaccurately claims -EOPNOTSUPP on
>   model removal
will be dropped in v16.
> - [Low] blk-iocost: sparse __rcu mismatches and redundant ifdef in
>   prfill/detach
The prfill will go through ioc_bpf_model() and the #ifdef block goes
away with the duplicated seq_printf(); the detach comment will be
rewritten to the actual teardown order.
> - [Low] blk-iocost: commit message claims bogus -EOPNOTSUPP rejection on
>   removal
Same fix as above, the message will not claim any -EOPNOTSUPP on
removal; the only one left is the documented NULL-link and partition
rejection at attach.

> It also noticed 1 related pre-existing issue this patch does not
> introduce:
> - [High] blk-iocost: torn 64-bit reads of ioc->params in
>   calc_vtime_cost_builtin() [4]
I'll take it up
separately.

Thanks,
Tao

> --
> 
> commit 8a71f60b071c249d3ca5b8b9aaa88e3dcad5402e
> Author: Tao Cui <cuitao@kylinos.cn>
> 
> blk-iocost: add BPF struct_ops cost model support
> 
> This commit adds BPF struct_ops support (iocost_model_ops) so a BPF
> program can price IOs for a block device under blk-iocost and switch
> between the attached BPF model and the builtin linear model via
> io.cost.model.
> 
>> and the model steps down when
>> the struct_ops link is deleted or the device is removed, at
>> which point the device reverts to the builtin model; a device
>> with no attached model rejects removal with -EOPNOTSUPP.
> 
> [Severity: Low]
> Is the last clause accurate?  Both ioc_rqos_exit() and ioc_bpf_unreg()
> return void, and writing "model=bpf" to io.cost.model without an
> attached model returns -EINVAL rather than -EOPNOTSUPP.  -EOPNOTSUPP is
> only returned by ioc_bpf_reg() for non-link registration, partitions,
> or non-mq queues, and by ioc_cost_model_write() for non-mq queues.
> 
>> diff --git a/block/blk-iocost.c b/block/blk-iocost.c
>> index 0ffe34bd95b73..49622bf69fe35 100644
>> --- a/block/blk-iocost.c
>> +++ b/block/blk-iocost.c
> 
> [ ... ]
> 
>> @@ -2599,7 +2725,7 @@ static u64 adjust_inuse_and_calc_cost(struct ioc_gq *iocg, u64 vtime,
>>  }
>>  
>>  static void calc_vtime_cost_builtin(struct bio *bio, struct ioc_gq *iocg,
>> -				    bool is_merge, u64 *costp)
>> +				    u64 calc_flags, u64 *costp)
>>  {
>>  	struct ioc *ioc = iocg->ioc;
>>  	u64 coef_seqio, coef_randio, coef_page;
> 
> [Severity: High]
> This problem wasn't introduced by this patch, but on 32-bit
> architectures can calc_vtime_cost_builtin() and
> calc_size_vtime_cost_builtin() suffer torn 64-bit reads of
> ioc->params.lcoefs[] [4]?
> 
> Both functions read the u64 coefficients locklessly while a concurrent
> io.cost.model write updates them.  On 32-bit systems that split u64
> loads into two 32-bit reads, combining halves from old and new values
> can produce a huge corrupted cost and stall cgroup I/O.
> 
> [ ... ]
> 
>> @@ -2923,8 +3139,24 @@ static void ioc_rqos_done_bio(struct rq_qos *rqos, struct bio *bio)
>>  {
>>  	struct ioc_gq *iocg = blkg_to_iocg(bio->bi_blkg);
>>  
>> -	if (iocg && bio->bi_iocost_cost)
>> -		atomic64_add(bio->bi_iocost_cost, &iocg->done_vtime);
>> +	if (iocg && bio->bi_iocost_cost) {
>> +		/*
>> +		 * A model switch reset re-anchors vtime and done_vtime
>> +		 * while bios priced by the old model are still in flight.
>> +		 * Their completion would pay the stale cost into done_vtime
>> +		 * and can push it past vtime, breaking the (vtime -
>> +		 * done_vtime) invariant the accounting relies on until new
>> +		 * IO advances vtime again. Clamp the payoff to vtime; the
>> +		 * excess is priced by a model that no longer exists and is
>> +		 * what the reset drops.
>> +		 */
>> +		u64 vtime = atomic64_read(&iocg->vtime);
>> +		u64 vdone = atomic64_read(&iocg->done_vtime);
>> +
>> +		atomic64_add(min(bio->bi_iocost_cost,
>> +				 vtime - min(vtime, vdone)),
>> +			     &iocg->done_vtime);
>> +	}
>>  }
> 
> [Severity: High]
> Does this clamp break wraparound and race with
> iocg_model_switch_reset()?
> 
> Every vtime shift in blk-iocost (including iocg_model_switch_reset())
> adds the same delta to both iocg->vtime and iocg->done_vtime, so an
> unconditional atomic64_add() already preserves (vtime - done_vtime) mod
> 2^64 and cannot push done_vtime past vtime.
> 
> With unsigned min(vtime, vdone), when vtarget = now.vnow -
> ioc->margins.target wraps below 0 near boot (or on 64-bit wraparound),
> done_vtime sits near U64_MAX while committed bios advance vtime past 0.
> min(vtime, vdone) then returns vtime, making the clamp 0 and dropping
> every completion payoff so iocg_is_idle() never returns true and the
> cgroup can never deactivate.
> 
> It also races with iocg_model_switch_reset() while the queue is
> unfrozen:
> 
> CPU0                              CPU1
> iocg_model_switch_reset()
>   atomic64_add(vtarget - vtime,
>                &iocg->vtime)
>                                   ioc_rqos_done_bio()
>                                     reads vtime < vdone
>                                     adds 0  <-- payoff dropped
>   atomic64_add(vtarget - vtime,
>                &iocg->done_vtime)
> 
> Two concurrent completions can also observe the same headroom and push
> done_vtime past vtime (underflowing vtime - vdone in ioc_timer_fn()),
> and the two extra atomic64_read() calls add cacheline traffic to every
> bio completion even without BPF.  Dropping the clamp fixes all of
> these.
> 
> [ ... ]
> 
>> @@ -2980,10 +3212,105 @@ static void ioc_rqos_queue_depth_changed(struct rq_qos *rqos)
> 
> [ ... ]
> 
>> +	if (ioc->attached_link) {
>> +		struct bpf_link *link = bpf_link_inc_not_zero(ioc->attached_link);
>> +		struct ioc_bpf_detach *d;
>> +
>> +		/* the closing link detaches through its own path */
>> +		if (!IS_ERR_OR_NULL(link)) {
>> +			d = kzalloc(sizeof(*d), GFP_NOIO);
>> +			if (d) {
>> +				d->link = link;
>> +				INIT_WORK(&d->work, ioc_bpf_detach_workfn);
>> +				queue_work(system_wq, &d->work);
>> +			} else {
>> +				/*
>> +				 * allocation failed: the eject is deferred
>> +				 * to the link's close path, which drops
>> +				 * the references through .unreg
>> +				 */
>> +				bpf_link_put(link);
>> +			}
>> +		}
>> +	}
> 
> [Severity: Medium]
> If kzalloc() fails here, does skipping link->ops->detach() leave a
> pinned or polled link stuck indefinitely?
> 
> Userspace waiting on poll() for EPOLLHUP or keeping the link pinned in
> bpffs will never observe device removal, and ops->bdev will keep the
> deleted gendisk and request_queue pinned until the link is manually
> destroyed.  Pre-allocating struct ioc_bpf_detach in ioc_bpf_reg() would
> make teardown infallible.
> 
> [ ... ]
> 
>> @@ -3535,14 +3862,37 @@ static u64 ioc_cost_model_prfill(struct seq_file *sf,
>>  		return 0;
>>  
>>  	spin_lock_irq(&ioc->lock);
>> -	seq_printf(sf, "%s ctrl=%s model=linear "
>> +	seq_printf(sf, "%s ctrl=%s ", dname,
>> +		   ioc->user_cost_model ? "user" : "auto");
> 
> [Severity: Medium]
> As reported by Tejun Heo on RFC v14 [1], should ctrl= be omitted when a
> BPF model is selected?  Printing it unconditionally emits "<dev>
> ctrl=auto model=bpf name=<name>", which contradicts the documented
> format showing only model=bpf and name=.
> 
>> +#ifdef CONFIG_BLK_CGROUP_IOCOST_BPF
>> +	{
>> +		const struct iocost_model_ops __rcu *ops;
>> +
>> +		rcu_read_lock();
>> +		ops = rcu_dereference(ioc->bpf_model);
>> +		if (ops)
>> +			seq_printf(sf, "model=bpf name=%.*s\n",
>> +				   (int)sizeof(ops->name), ops->name);
>> +		else
>> +			seq_printf(sf, "model=linear "
> 
> [Severity: Low]
> As reported by Tejun Heo on RFC v7 [2], can this use ioc_bpf_model(ioc)
> directly instead of the #ifdef block and duplicated linear
> seq_printf()?  Declaring local ops as __rcu and dereferencing ops->name
> also triggers sparse address-space and noderef warnings; similarly,
> ioc_detach_model() compares ioc->bpf_model == ops directly without
> rcu_access_pointer() or ioc_bpf_model().
> 
> [ ... ]
> 
>> @@ -3573,15 +3923,68 @@ static const match_table_t i_lcoef_tokens = {
> 
> [ ... ]
> 
>> +		/*
>> +		 * The payoff paths normally restore inuse when the debt
>> +		 * drains; restore it here since the state is dropped
>> +		 * wholesale.
>> +		 */
>> +		propagate_weights(iocg, iocg->active,
>> +				  iocg->last_inuse ?: iocg->weight, true, &now);
> 
> [Severity: Medium]
> Does this collapse inuse to 1 for healthy, debt-free cgroups that
> previously paid off debt?
> 
> When iocg_pay_debt() restores normal weight after debt drains,
> __propagate_weights() saves the pre-update inuse (1) into
> iocg->last_inuse.  Unconditionally passing iocg->last_inuse here drops
> a non-debtor's inuse back to 1 and starves its I/O share; restoring
> from last_inuse should only run when abs_vdebt was non-zero.
> 
> [ ... ]
> 
>> @@ -3632,35 +4034,72 @@ static ssize_t ioc_cost_model_write(struct kernfs_open_file *of, char *input,
> 
> [ ... ]
> 
>> +	/*
>> +	 * Reset before freezing: the waiters queued with the old prices
>> +	 * are released here, so freezing the queue below no longer waits
>> +	 * on them.
>> +	 */
>> +	if (switch_model) {
>> +		spin_lock_irq(&ioc->lock);
>> +		iocg_model_switch_reset(ioc);
>> +		spin_unlock_irq(&ioc->lock);
>> +	}
>> +
>> +	memflags = blk_mq_freeze_queue(q);
>> +	blk_mq_quiesce_queue(q);
>> +
>> +	spin_lock_irq(&ioc->lock);
>>  	if (user) {
>>  		memcpy(ioc->params.i_lcoefs, u, sizeof(u));
>>  		ioc->user_cost_model = true;
>>  	} else {
>>  		ioc->user_cost_model = false;
>>  	}
>> +	if (!(switch_model && old_model))
>> +		ioc_bpf_model_set(ioc, model);
>>  	ioc_refresh_params(ioc, true);
>>  	spin_unlock_irq(&ioc->lock);
> 
> [Severity: Medium]
> Can old-model debt, delays, and waiters re-accumulate between
> iocg_model_switch_reset() and blk_mq_freeze_queue(q)?
> 
> On a linear-to-bpf switch, ioc->bpf_model is still NULL during that
> gap, so concurrent bio submissions and merges keep pricing under the
> linear model, can re-queue waiters (stalling the queue freeze), and
> leave linear-priced abs_vdebt and delay intact after the BPF model is
> installed.  The same window applies when switching from bpf to linear
> with new coefficients before ioc->params.i_lcoefs is updated.  Running
> iocg_model_switch_reset() again under ioc->lock after freezing and
> updating the model would close this gap.
> 
> [ ... ]
> 
>> @@ -3703,6 +4142,205 @@ static struct blkcg_policy blkcg_policy_iocost = {
> 
> [ ... ]
> 
>> +	/* the order of ioc_qos_write() */
>> +	memflags = blk_mq_freeze_queue(q);
>> +	mutex_lock(&q->rq_qos_mutex);
>> +
>> +	ret = -ENODEV;
>> +	if (!disk_live(bdev->bd_disk))
>> +		goto out;
>> +
>> +	ioc = q_to_ioc(q);
>> +	if (!ioc) {
>> +		ret = blk_iocost_init(bdev->bd_disk);
>> +		if (ret)
>> +			goto out;
>> +		ioc = q_to_ioc(q);
>> +	}
>> +
>> +	if (ioc->attached) {
>> +		ret = -EBUSY;
>> +		goto out;
>> +	}
> 
> [Severity: Medium]
> Does freezing the queue here stall both the disk and global BPF
> struct_ops operations on old-model waiters?
> 
> bpf_struct_ops_link_create() holds the kernel-wide update_mutex across
> st_ops->reg(), and bio submitters sleeping on iocg->waitq in
> ioc_rqos_throttle() hold q->q_usage_counter.  Calling
> blk_mq_freeze_queue(q) before checking disk_live() or ioc->attached and
> before releasing waiters via iocg_model_switch_reset() forces the
> freeze (and all unrelated struct_ops operations) to wait until
> throttled cgroups drain their old-model debt.  Taking q->rq_qos_mutex
> first and only freezing when !ioc needs one-time blk_iocost_init()
> would avoid this.
> 
> [ ... ]
> 
>> +	ops->bdev = bdev;
>> +	ret = 0;
>> +	goto done;
> 
> [Severity: High]
> As reported by bot+bpf-ci@kernel.org on RFC v7 [3], does overwriting
> ops->bdev without guarding against multiple links on the same
> struct_ops map leak bdev references and cause a use-after-free?
> 
> BPF_F_LINK struct_ops maps remain in BPF_STRUCT_OPS_STATE_READY after
> link creation, so userspace can create multiple links sharing the same
> kvalue.data (ops).  When a removed disk's dev_t is reused before
> ioc_bpf_detach_workfn() runs .unreg():
> 
> CPU0 (link1 / disk1)              CPU1 (link2 / disk2, same dev_t)
> del_gendisk(disk1)
>   ioc_rqos_exit()
>     queue_work(detach_workfn)
>                                   ioc_bpf_reg(ops, link2)
>                                     ioc2->attached = ops
>                                     ops->bdev = bdev2  <-- leaks bdev1
> ioc_bpf_unreg(ops, link1)
>   bdev = ops->bdev (bdev2)
>   ioc2->attached_link != link1
>   ops->bdev = NULL
>   blkdev_put_no_open(bdev2)
>                                   ioc_bpf_unreg(ops, link2)
>                                     if (!bdev) return  <-- skips detach
>                                   frees ops & link2
>                                   I/O on disk2 -> ops->calc_cost()
>                                     <-- use-after-free
> 
> Because bpf_struct_ops_map_link_dealloc() also calls .unreg() without
> update_mutex, concurrent link1 close and link2 registration on
> different queues race directly on ops->bdev.
> 
>> +out:
>> +	blkdev_put_no_open(bdev);
>> +done:
>> +	mutex_unlock(&q->rq_qos_mutex);
>> +	blk_mq_unfreeze_queue(q, memflags);
>> +	return ret;
>> +}
> 
> [Severity: High]
> Can jumping to out: cause a use-after-free on q by dropping bdev before
> unlocking q->rq_qos_mutex and unfreezing the queue?
> 
> When a concurrent del_gendisk() and put_disk() trigger the !disk_live()
> check, ioc_bpf_reg() can hold the final reference to bdev.
> blkdev_put_no_open(bdev) then synchronously runs put_device() ->
> disk_release() -> blk_put_queue() -> blk_free_queue(q), which calls
> blk_mq_release(q), unregisters the still-held freeze lockdep keys, and
> schedules RCU freeing of q while ioc_bpf_reg() is in sleepable context
> before mutex_unlock() and blk_mq_unfreeze_queue() touch q.  Unlocking
> and unfreezing should happen before blkdev_put_no_open(bdev).
> 
> [ ... ]
> 
>> +	case offsetof(struct iocost_model_ops, name):
>> +		memcpy(ops->name, uops->name, sizeof(ops->name));
>> +		return 1;
>> +	case offsetof(struct iocost_model_ops, bdev):
>> +		/* kernel-owned; the BPF program cannot set it */
>> +		ops->bdev = NULL;
>> +		return 1;
> 
> [Severity: Medium]
> Should ops->name be validated before copying it into the key=value
> io.cost.model output?
> 
> Raw memcpy() allows spaces, newlines, '=', control characters, or an
> empty string to be printed verbatim by ioc_cost_model_prfill(),
> breaking userspace parsers; other struct_ops users use
> bpf_obj_name_cpy() and reject empty names.  Also, returning 1 for bdev
> bypasses bpf_struct_ops's non-zero check and silently ignores non-NULL
> userspace pointers instead of returning 0 to reject them with -EINVAL.
> 
> [1] https://lore.kernel.org/r/e7400e9857d370843a5e9f099ca470fb@kernel.org
> [2] https://lore.kernel.org/r/4412563645504aa9a87d3cafd544c97c@kernel.org
> [3] https://lore.kernel.org/r/708eecd95cb24c85757f7f217915bfbb2bbd855b8f963a4cc32aa61ad6031034@mail.kernel.org
> [4] https://sashiko.dev/#/bug/linux-4c7e36ef-fced-4307-b8b1-5e5dd7a97a5f
> 

