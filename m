Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847278;
	b=FKaW0cMX05ERInDwUNsGGjmQ1CcXOyKTV3mrFU5DDkcgWUZK33emODfRzlHHdlNb2o1a
	 o5JPXMnquAVMhCr5HJ0L5wMwB5kLTJLJsNss5V3V3blpL1E3LfdFLSAmssUy0b3vH0J5/
	 uC4bA/s11OeqJDWvxhdWLcPShSCqFrs0qeX9eCAyDqhpFW69Xjnce8pXFswSXNPyVcURz
	 fJq/ifHHV+mZIoQOnWPsNYY3LvpzecdW7HAyZhCEWBvIb9VHtF5oHEETj1SUkMl+BR2QV
	 CnmXZxIAtUU/D5sWWEEa2IZUduXLyZWahJFyQlNFsvi7HSEoYHPW+nEh3zcsYrTxawQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847278;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=64mcoBXYn5rq4IRPnlJv2m+Lwdn5mjQ9AiAZLI4+vig=;
	b=Ia5clKG7BfwrcHhyvXlL6sRe18GScJp63t3ZInky/iDYamXNvZ7IQ2/30QaqAuAv8lF7
	 avKbmXeg1Nd5slI/AN551jSA49xwf5bhr9ulBSzEoYcfLvEc/CbOt1g6UT2bqjfDGszXO
	 oN4VqJkTzs66mzDzjbuxGncDkCQEP+zzC1GW2OtDWNILWFA6RmBCagfEKEUKKROkhMKne
	 r6SIDmn3D1xI5wTYrAq9D8MOFgkxFqlBn35jLwn2iLAa7DjBrUCyC63GftNR0S5oYBngw
	 3qUkF8WHW2VAKtvrzcF6tTSXWuMsIoSRWBCyvgjH1uFBRSM8IBIT8UblhbsjQvPTU5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+JXr2lg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3221A606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 10:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+JXr2lg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83F3A1F000D9;
	Mon, 21 Dec 2026 10:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847277;
	bh=64mcoBXYn5rq4IRPnlJv2m+Lwdn5mjQ9AiAZLI4+vig=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q+JXr2lgh1EXc9k2Y8lT0twYUEBfNWheVJPfWMygiSu3waGxB4orot3hw1qEHDXEv
	 4q8cSnOSQRB+qrNZj1G7Rncy33JJ4xiOp3YgFubzpjHrw3EZRFMESi5rR5j2trrJOb
	 TF2r+LiZ8SrLguD4kb2+g5crbiOqEML4F7VzLPgRFBQpZ/6QjE1mqOnVqFCEEyvacp
	 Ol4zVrDVKW3hLqw+NzAVVQupX4MzmZ0WOczZWkYACzZtkzjSjRCCRlxplyvXtEP6vW
	 tsrHabOcpMrdqcK5Zcd0J5F3baLfls7FDdIWgjtr7wH2/hPK8cIIMDQajINLGgBSVG
	 99QL6rZ3Kqywg==
Message-ID: <sashiko-outbox-281398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 3/4] cgroup/rstat: Use per-CPU locks to build
 flush lists
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Cc: bpf@vger.kernel.org, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com
In-Reply-To: <e137a4d9bf5be90a76afeb760a28df924cffaca7.1797845576.git.zhouchuyi@bytedance.com>
References: <cover.1797845576.git.zhouchuyi@bytedance.com>
 <e137a4d9bf5be90a76afeb760a28df924cffaca7.1797845576.git.zhouchuyi@bytedance.com>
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
Date: Mon, 21 Dec 2026 10:01:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cgroup/rstat: unaligned struct rstat_backlog causes cacheline
  false sharing
--

commit 27fecabb829f38b7f74e2f728a82df1a2b9aab4c
Author: Chuyi Zhou <zhouchuyi@bytedance.com>

cgroup/rstat: Use per-CPU locks to build flush lists

This commit adds a per-CPU spinlock to struct rstat_backlog and uses it to
serialize draining the backlog and building the flush list in
css_rstat_flush(), acquiring the subsystem rstat lock only when the resulti=
ng
flush list is non-empty.

> diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
> index 70db2055d0548..07758aee1a618 100644
> --- a/kernel/cgroup/rstat.c
> +++ b/kernel/cgroup/rstat.c
> @@ -13,6 +13,7 @@
> =20
>  struct rstat_backlog {
>  	struct llist_head lhead;	/* lockless update list head */
> +	spinlock_t lock;		/* serializes flushers for this CPU */
>  	seqcount_spinlock_t seq;	/* odd while this cpu is being flushed */
>  };

[Severity: Medium]
Can placing lock and seq in the same unaligned struct rstat_backlog as lhead
cause cacheline false sharing?

On 64-bit kernels, struct rstat_backlog is 16 bytes with 8-byte alignment in
both rstat_base_backlog and ss_rstat_init()'s alloc_percpu() allocation.
Remote flushers in css_rstat_flush() now acquire and release backlog->lock
and update backlog->seq across __css_rstat_lock() waits and flush callbacks.

Those remote writes bounce the cacheline away from local hot-path producers
calling llist_add() on backlog->lhead in __css_rstat_updated().  Without
cacheline alignment, it also shares a line with adjacent per-CPU data like
the root css->rstat_cpu allocated after it in cgroup_init_subsys().

Commit "cgroup/rstat: Stagger concurrent scans of per-CPU backlogs" reduces
contention on backlog->lock, but leaves this false sharing intact.  Aligning
struct rstat_backlog to SMP_CACHE_BYTES and placing lhead on a separate
cacheline from lock and seq would avoid it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797845576.gi=
t.zhouchuyi@bytedance.com?part=3D3
