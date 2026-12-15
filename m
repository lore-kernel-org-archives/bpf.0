Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352954;
	b=1Bm/rgyjuLxdsIE9verFmSya+WF6QCshsBI65qSqURoN1aZOGVcKJFUOqXSZ0qGS+5+L
	 qmMxBM6brw6dDKyNaoZe0PJqLF0SdPzlxGY1Y7ap1FJaJx1Q6gqYY6gpqLNBPbjm95kMu
	 J+BZNy+lCr0hC6w1UBIVUWmUl5FdNYRcVQ5t0Iha96fUEK5nW2UqoIYucZeC3osrD/dRu
	 rUve1IqNr2RxKpYq6oHNJT3VjhL64SOe+58e5YKc+3KaGJEnodK7DpKyKa093WrLxLqeU
	 +lwE95xVsPCZdK0wPSdUsnjA7B8W4gQcrtWFvV017wgiHgp90K9ZiADuBv2EDtRH65g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352954;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GF0UM5R2q0Ko0H31IQaquvgh4OcweP8ZUcD2oPp375g=;
	b=0Foz7VImnYJ9Fq5EIC9mWN8bN81DrLaM1dkA/oyo7xfnCwglxbenp1pdjZ4W9rZ3wjel
	 jtZTQfHhypsocaSpPmrwKEz/doQlMBne1+bekwcixt7OR/Z1N3dJyLAEnIkB8obRmSeq9
	 vYfdiLNwiqUtkghHL9kTjdGDQhw9OzT3ZpUnnDxInLZRVyFkO4rB9usZt+jvy2DmQfX/t
	 U8W/xju8MHn6ssGPZCk9xP7t5+XTKC2MXvJE8uFinAoUHtiU6AwdNqzMGu2QC55NapTr/
	 oX+SqzkmCLUzhhjG7gIcuV1ZtbZHVmHgqKmhU5vaplUytQIqoxsUKA66v8aXJSdq7FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iyp596eP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E59606A32D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iyp596eP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEE5C1F00936;
	Tue, 15 Dec 2026 16:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352953;
	bh=GF0UM5R2q0Ko0H31IQaquvgh4OcweP8ZUcD2oPp375g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iyp596ePT08wnLZQ1raJzfDYg1Pf4W8KSMMvHNsfngzC7erOWnCVZSC3rcxUueZg2
	 ST1peS+kquctkQXRvQjaf6ukKqHxkrQX+0UAakyZ15ws4Az3gH525N3/WUc9s1n/a/
	 VKJEtNskJai4QYQmXHmHT9Fvzn+uVf1ShJ+ab8IqwdHAuumkzR5ft/iQShrWRXe9/f
	 x4naGFgQ+9O2k0L3FVr7nKEzI6gdiBaQPAxe2MLagdCa9J69rK3hUtifvxHD0eYQzP
	 vHKnoLjtwm64NRPU0tuzwjFM4ncdNmSIzpogGVliGKyTcvGorCkar0qHt4YE+gl40k
	 OMwvbkYJhSc6g==
Message-ID: <sashiko-outbox-271089@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v10 1/4] net: dql: add completion coalescing
 for software interfaces
Reply-To: sashiko-reviews@lists.linux.dev
To: "Simon Schippers" <simon.schippers@tu-dortmund.de>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261214164113.34508-2-simon.schippers@tu-dortmund.de>
References: <20261214164113.34508-1-simon.schippers@tu-dortmund.de>
 <20261214164113.34508-2-simon.schippers@tu-dortmund.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 16:42:33 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: dql: __dql_completed_batched() hold path bounces
  stall_thrs cacheline
- [Low] net: dql: cross-CPU local_clock() drift delays batched flush
  past coal_usecs
- [Low] net: dql: __dql_completed_batched() last_reap store races with
  sysfs
--

commit de9fd2acfd6d0a20803bd1185f44833f8d9587ec
Author: Simon Schippers <simon.schippers@tu-dortmund.de>

net: dql: add completion coalescing for software interfaces

This commit adds dql_completed_batched() to batch single-object
completions for software queues over a configurable coal_usecs window
before calling dql_completed().

> diff --git a/lib/dynamic_queue_limits.c b/lib/dynamic_queue_limits.c
> index acef6a35ba3dd..91ab6cf77cdd8 100644
> --- a/lib/dynamic_queue_limits.c
> +++ b/lib/dynamic_queue_limits.c

[ ... ]

> @@ -187,6 +188,110 @@ void dql_completed(struct dql *dql, unsigned int co=
unt)
>  }
>  EXPORT_SYMBOL(dql_completed);
> =20
> +bool __dql_completed_batched(struct dql *dql, unsigned int pending)
> +{

[ ... ]

> +	/* Always flush more than ->limit, as the queue may be stopped */
> +	now =3D local_clock() >> DQL_COAL_NS_TO_USECS_SHIFT;
> +	if (now - dql->coal_last_flush < usecs && pending <=3D dql->limit)
> +		goto hold;

[Severity: Low]
Can cross-CPU local_clock() drift delay a flush past coal_usecs, rather
than only flushing early as stated in the commit message?

On systems where sched_clock is unstable across CPUs, local_clock() is
monotonic only per CPU and can drift between CPUs by up to a tick.  If
CPU B's clock is ahead of CPU A's by delta, a flush on CPU B records
coal_last_flush =3D clock_A(t0) + delta.  A later check on CPU A at
t0 + dt with delta <=3D dt < delta + usecs computes
now - dql->coal_last_flush =3D dt - delta in [0, usecs) without
underflowing, holding the batch until t0 + delta + usecs and delaying
DQL limit recalculation by up to the cross-CPU skew.

[ ... ]

> +	if (!usecs || READ_ONCE(dql->stall_thrs))
> +		shift =3D 0;
> +	else
> +		shift =3D fls(dql->limit >> 4);

[ ... ]

> +	if (!READ_ONCE(dql->coal_step_shift)) {
> +		now_j =3D jiffies;
> +		stall_thrs =3D READ_ONCE(dql->last_reap) !=3D now_j ?
> +			     READ_ONCE(dql->stall_thrs) : 0;

[Severity: Medium]
Does this hold path bounce the enqueue cacheline on every held completion
when dql->limit < 16 and stall detection is disabled?

When coal_usecs > 0 and stall_thrs =3D=3D 0, fls(dql->limit >> 4) evaluates
to 0 whenever dql->limit < 16 (for example on veth, which accounts one
unit per packet at low to moderate rates), leaving coal_step_shift at 0.
Because neither this path nor dql_check_stall() updates dql->last_reap
while stall_thrs =3D=3D 0, READ_ONCE(dql->last_reap) !=3D now_j stays true
after one jiffy, so every held-back completion reads dql->stall_thrs
from the enqueue cacheline that dql_queued() dirties on the producer CPU.

> +		if (unlikely(stall_thrs)) {
> +			/* Read last_reap again after stall_thrs. Pairs with the
> +			 * smp_wmb() in bql_set_stall_thrs().
> +			 */
> +			smp_rmb();
> +			last_reap =3D READ_ONCE(dql->last_reap);
> +			if (time_after_eq(now_j, last_reap + stall_thrs)) {
> +				dql->coal_last_flush =3D now;
> +				goto flush;
> +			}
> +			/* Enabling stall detection after jiffies was read
> +			 * sets a later last_reap
> +			 */
> +			if (time_after(now_j, last_reap))
> +				dql->last_reap =3D now_j;
> +		}

[Severity: Low]
Can this plain store to dql->last_reap race with bql_set_stall_thrs() in
net/core/net-sysfs.c and move dql->last_reap backwards?

CPU0 (__dql_completed_batched)      CPU1 (bql_set_stall_thrs)
now_j =3D jiffies (T0)
last_reap =3D READ_ONCE(dql->last_reap)
time_after(T0, last_reap) =3D=3D true
                                    stall_thrs =3D 0
                                    ...
                                    dql->last_reap =3D jiffies (T1 > T0)
                                    smp_wmb()
                                    dql->stall_thrs =3D value
dql->last_reap =3D T0  <-- overwrites T1 with older T0

The store also lacks WRITE_ONCE() while racing with the unlocked store in
bql_set_stall_thrs().  Moving dql->last_reap backwards can cause a
spurious stall_cnt/stall_max update if stale bits remain in dql->history.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214164113.3450=
8-1-simon.schippers@tu-dortmund.de?part=3D1
