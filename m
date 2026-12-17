Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518480;
	b=QQqREnsXovbhFvjFvWEEAOAwjjrzOW0dUEzRAogXfRMM/2VhBlEPOTel6eFezFqxLM8c
	 Q5J3OS0PEaXdCN+CSI+VHVBdQyx3G2Ow+FChF4Qcy2CePLlDORMn6g/AQHBDK4z+wg+WV
	 sYG1KBy6OPY0mIhROaMj8Wior0Ap0TkIQkLBCaBpbQCGO7gmZGQyjdJJB06YYJ0Iy8Ylp
	 jXpXLM7C4Mt+zAtUg4nsTjl8w+GUbUDc3b1hWHn79il63M4BFNhwfaLiOFIxfZ9b8lPAF
	 ts6DfUTZsWGYJSYmf7s7PB+OgQS/10oqvLy5FsmhXxgmNzTROa/TuW4BhSIhpYHDA3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518480;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TogF3skXiDsMDdybnrRX2WSsV0P7aXInAay/sY/zvwg=;
	b=A1Z3/vemuBRmBzralZgvKqI06B4QFHqCoJhIvhGzMwzwp7Ua5MJBGZUjuslf7p+ZhLlP
	 EvsLOywUnOkef6zqz2pF/mj41qKK8p7ec2YM3shYq8qSUBnMRep+O8vUwV5ssEHO0SEN2
	 l9adhvoyOmcX8USG3SkO0088K7+K0u538kACO12ht9GRodlffoX74fcHxcNxYkxbDZs87
	 eJVDE6o6itp0jPNO0MBiP1A/eIW1kI6d2sQEllu2qQg954G+lT25jdaN1IFaNUyscUY/h
	 VDcBaRZ5v5LhrR2vXCr7Kdu66udP4MaC2cg6bw3KfI9MCj5aMhc3M4UxjTb1FuCFeyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkEIPTpA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13039606A336
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 14:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkEIPTpA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEB321F01564;
	Thu, 17 Dec 2026 14:41:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518479;
	bh=TogF3skXiDsMDdybnrRX2WSsV0P7aXInAay/sY/zvwg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=JkEIPTpAh5KCPxcAui0OuNVDT4nMfTX/mtICq567domaiUu7ELiMm6jymZYEwKbqr
	 9Sqryj+A5ZkG7zGqPKsVRJpjTI8E/zPME3iiVzkUIc6bmYC+8Cmd6EAbt9nP4QGh01
	 i+YARRpLBHVmUWuXfKny2O13IJUtdHBzD2ad13k43LOlFvTgmwPlZJRVTaVPVxdmO3
	 eqTqixx6NMvDcyVEW+YaKJgKzGlaRQNg2ibWrbZ6RoRh0kekBoyvJphb7fD8b1ytqO
	 1vXP8RV8EQlL0glEqM4IOhKw9O0aQ7O617n2x/x7ZUVeRWFRpTyFQWHOzcaT1xYImD
	 5z5d1gcAHW8gw==
Message-ID: <sashiko-outbox-275502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 06/12] net: run the legacy XDP program after
 multi links
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolay Aleksandrov" <razor@blackwall.org>, bpf@vger.kernel.org
In-Reply-To: <20261217134102.1002987-7-razor@blackwall.org>
References: <20261217134102.1002987-1-razor@blackwall.org>
 <20261217134102.1002987-7-razor@blackwall.org>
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
Date: Thu, 17 Dec 2026 14:41:19 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: missing RCU sync when moving legacy XDP prog to multi
  link
- [Medium] net: unconditional synchronize_net() in xdp_mprog_free()
  stalls RTNL
- [Medium] net: overloaded bundle rcu_state in xdp_mprog_commit() stalls
  RTNL
- [Low] bpf: non-standard multi-line comment style in
  xdp_mprog_validate()
--

commit 5f7c84b84ce7c0b8f6fa24efb3b5541a5e182338
Author: Nikolay Aleksandrov <razor@blackwall.org>

net: run the legacy XDP program after multi links

This commit allows a legacy netlink or BPF_XDP link program to coexist
with XDP multi links on the same device and mode by running the legacy
program from an RCU tail pointer inside the multi-link wrapper.  When
the last multi link is detached, the legacy program is reinstalled
directly on the device.

> diff --git a/net/core/xdp_mprog.c b/net/core/xdp_mprog.c
> index 8eb7c52cfa5d3..ee9ca95ff1a23 100644
> --- a/net/core/xdp_mprog.c
> +++ b/net/core/xdp_mprog.c

[ ... ]

> @@ -98,15 +102,28 @@ static void xdp_mprog_commit(struct xdp_mprog *chain,
>  			     struct bpf_mprog_entry *entry,
>  			     struct bpf_mprog_entry *entry_new)
>  {
> -	if (entry !=3D entry_new) {
> +	if (entry !=3D entry_new)
>  		rcu_assign_pointer(chain->entry, entry_new);
> -		bpf_mprog_defer_sync(entry);
> -	}
> +	bpf_mprog_defer_sync(entry);
>  	bpf_mprog_commit(entry);
>  }

[Severity: Medium]
Does moving bpf_mprog_defer_sync(entry) outside the entry !=3D entry_new
check overload entry->parent->rcu_state and cause unnecessary RCU stalls
under rtnl_lock()?

In-place link updates via xdp_mprog_update_link() call bpf_mprog_replace(),
which leaves the peer buffer untouched and sets *entry_new =3D entry.
Resetting entry->parent->rcu_state here causes the next
xdp_mprog_attach_link() or xdp_mprog_detach_link() to stall in
non-expedited synchronize_rcu() inside bpf_mprog_peer() while holding
rtnl_lock() whenever bpf_prog_change_xdp() does not run synchronize_rcu()
(on non-x86, or on x86 when programs are shared across devices).

Pure xdp_mprog_attach_link() also resets entry->parent->rcu_state, so
provisioning a device with a multi link followed by a legacy program
triggers unnecessary synchronize_rcu_expedited() broadcast IPIs in
xdp_mprog_set_legacy() under rtnl_lock(), even though no link was removed
or replaced and bpf_mprog_exists() already rejects attached members.

Keeping bpf_mprog_defer_sync(entry) inside if (entry !=3D entry_new) and
tracking a separate RCU state in struct xdp_mprog updated only on link
detach or in-place replace would avoid both stalls.

> +static void xdp_mprog_set_tail(struct net_device *dev, enum bpf_xdp_mode=
 mode,
> +			       struct xdp_mprog *chain, struct bpf_prog *legacy)
> +{
> +	struct bpf_prog *old;
> +
> +	if (legacy)
> +		bpf_prog_inc(legacy);
> +	old =3D rcu_replace_pointer_rtnl(chain->legacy, legacy);
> +	bpf_prog_change_xdp(old ? dev_xdp_prog(dev, mode) : NULL, legacy);
> +	if (old)
> +		bpf_prog_put(old);
> +}

[Severity: Medium]
Can moving a program from the legacy XDP slot into a multi link run that
program twice on the same packet on weakly-ordered architectures?

xdp_mprog_set_tail() clears or replaces chain->legacy without recording or
waiting for an RCU grace period.  bpf_prog_change_xdp() does not guarantee
synchronize_rcu(): arch_prepare_bpf_dispatcher() returns -ENOTSUPP on
non-x86 architectures (ARM64, PowerPC, RISC-V), and on x86 it skips
bpf_dispatcher_update() if the program is also attached on another device.

In xdp_mprog_run(), loading chain->legacy has no data dependency on
chain->entry or fp->prog and no read barrier, so a weakly-ordered CPU can
pair a speculatively loaded old chain->legacy with a newly updated link:

CPU0 (control plane)              CPU1 (RX in xdp_mprog_run)
                                  speculates load of chain->legacy (P)
xdp_mprog_set_tail(..., NULL)
  chain->legacy =3D NULL
xdp_mprog_update_link(..., P)
  WRITE_ONCE(fp->prog, P)
                                  loads fp->prog (P)
                                  runs P -> returns XDP_NEXT
                                  runs stale chain->legacy (P) <-- twice

Recording a deferred RCU state cookie when xdp_mprog_set_tail() clears or
replaces a non-NULL legacy program and waiting on it via
cond_synchronize_rcu_expedited() in xdp_mprog_attach_link() and
xdp_mprog_update_link() would prevent duplicate execution without adding a
hot-path barrier to xdp_mprog_run().

[ ... ]

> @@ -129,6 +149,11 @@ static void xdp_mprog_free(struct net_device *dev, e=
num bpf_xdp_mode mode,
>  	const struct bpf_mprog_fp *fp;
>  	struct bpf_prog *prog;
> =20
> +	if (rcu_access_pointer(chain->legacy)) {
> +		/* Packets in flight must not skip the legacy prog. */
> +		synchronize_net();
> +		xdp_mprog_set_tail(dev, mode, chain, NULL);
> +	}
>  	rcu_assign_pointer(chain->entry, &xdp_mprog_empty);

[Severity: Medium]
Does the unconditional synchronize_net() in xdp_mprog_free() stall
rtnl_lock() during multi-device link teardown and duplicate an RCU grace
period on x86?

Every caller holds rtnl_lock(), so synchronize_net() always upgrades to
synchronize_rcu_expedited() and broadcasts IPIs to all CPUs.  When a
daemon exits and closes N multi links across devices that also run a
legacy program, bpf_xdp_link_release() -> xdp_mprog_detach_link() ->
xdp_mprog_reinstall() -> xdp_mprog_free() serializes N expedited IPI
storms while holding global rtnl_lock().

On x86, tearing down the last multi-link chain also already runs a full
synchronize_rcu() inside dev_xdp_setup() -> bpf_prog_change_xdp() ->
bpf_dispatcher_update() after reinstalling the legacy program, so
xdp_mprog_free() immediately waits a second time.

Polling an RCU state recorded right after bpf_op() avoids the redundant
grace period, and deferring the tail clear and bpf_prog_put()
asynchronously (after dropping the dispatcher user on reinstall) avoids
holding rtnl_lock() across expedited IPIs.

[ ... ]

> @@ -169,10 +196,13 @@ static int xdp_mprog_validate(struct net_device *de=
v, enum bpf_xdp_mode mode,
>  		return err;
> =20
>  	/* The installed wrapper fixes the driver's fragment capability even
> -	 * when replacing the only member
> +	 * when replacing the only member. Without a chain the first member
> +	 * must match the legacy program, which is reinstalled in the
> +	 * wrapper's place when the last member goes away
>  	 */

[Severity: Low]
This isn't a bug, but BPF code uses the modern kernel multi-line comment
style where the opening /* goes on its own line and the text starts on the
next line.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217134102.1002=
987-1-razor@blackwall.org?part=3D6
