Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298333;
	b=GV0cKF6g5ntd5YNCczS+y6s6nGLLNCh7YLrbboy275Kqw6e8ZT+2UOs3x5kzHf/3HmaB
	 H/oLXQcY92Mj9osj/zOzXFZPby4dlQg7uup6Qi+rPFqmTWyl+xR5Ate27IIaB5g8q6ex3
	 jlseOJS4OtYKfsL0cjajCKjUdqDNIYqzPIRn1MNAMZ8LKspZ5ussXBWhWih3cBlv6HyfL
	 wJsDbvnIwgTDyb3r18j8D6GOGUnXcKzO60PxsYAZBJF+gxTbv6NTGpqVtCPfhBDTaZMGm
	 wusHU5/q7B1Ttzi2ha0aFjaCT1cAtSUP97kvWaw5Z7wEz9M/d8s4IN1yseakMJAMUyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=50S820Ds430rbymsB0EVWy1E5syg/SZU/gV65u1zEPQ=;
	b=5K/Mdt1O2dOetkZWhAxy2hGvUMFdepVp0ELXVTCp56YccDyaL91fpVqpToEt+bxCd7VX
	 WYh4PDHr0frOkqVt9ZtFUPPc9hyiokKfu/1+dTx2DbjfYcI2SwoaQTlUgo/xMWw5fVhUb
	 bosSa9bZJNh8GzYMfHwy3eub3FtziJX3kRRdqGQZrbsOWFz8IK9NHFsZXOHLV4Cnignco
	 zM/LqePQj8KJtv75GxF6gSWUwVIF79MBCfTtPvAF/w39/SG5/Fi20R7pm+rs9Gm/w0hDL
	 NRANpuOLM/MGKr8/FBY7ug2WRe5+aDghE/FKNEwfEpe0cCxVdb3TnlF5fhFQrEZ+8PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jo9c2uxs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A42606A332
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 11:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31A42606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jo9c2uxs
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-483d290f398so7223560fac.2
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 03:45:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796298332; cv=none;
        d=google.com; s=arc-20260327;
        b=HRAZsw7ILaZJXATPit54ry7K3e6/SmCuvsBrORdeeDpG3sDf2sQKDVxHebAOIKW8W6
         I3VsB2NUNyrfBiNnUEwXeegMW/beLbwuI4hZOgnKZPbURlJPRm+ZmQHSMAPQnu9f/WDT
         hFFYmqYfvIukzFctyLUjfBf33N7/gsaH/fRzgUfHxDiIAJRXGtjiYYU+jHz6bTPgG925
         6twnuf+hIC8l2+QYC2iaGrTfx1FwbColLSmn755IMy0bKbxYwDBqlKNgHrVozkeQEPB3
         7GRskfVDRqtJWHtMrMgdZr31QKzwZSJmqC26+TDwh8Y3eEXJxFGsSu+sfCOPcApKBF2I
         LDrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=50S820Ds430rbymsB0EVWy1E5syg/SZU/gV65u1zEPQ=;
        fh=b1fcqk2qo62BDBRAgV0PnSpVkdBsyrEOnkmyZ3kq3V0=;
        b=Q61y98D5RPmRytx0xnr7fTQ+ro5LuF8dU+dMkIsgCNDyqE4sBuUDXX1Aq/QP7tVyrZ
         /AC7qUwE5NilXzq62goyafR2y8tzoFsQ/0Qlzt04CegmnOymmmPwVRdKBAYBgfh6BSDK
         AtjU0mMGHfUQ+0iK0VdNuGmuT4+C+LO0//7iAsplvD87tDUUXZLpGhjJmwzdH1ryt4ek
         KOnR0AVRnRq3GtmtVKf8J+1cuAiIyDoCAytAm4q5v7DQUN7CcInjYsGxtAbtWh6peK41
         C+A3u+sCNwpKfOhUwvDSao3iRFPsNC/yHsqjGKWpN2pN9WwNXDVEfKW+drLw5GyTxpyb
         rq2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796298332; x=1796903132; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=50S820Ds430rbymsB0EVWy1E5syg/SZU/gV65u1zEPQ=;
        b=jo9c2uxs+t9Ez+FQw9mIbsgp2R2Hqlrexy74PiMHzn9MLT8iJ0RM1DTZq5wDB6s3oy
         LXGtYX4gfFQram2t71fdMppsh3KReH0/V7cZn6mwj4APLpwm6fnPR1zRuXDWg+KUVP1L
         Cbvm363dMTIRpg6sCdMqNbEH848OKoZONjf5FhWIZbGwvlkrzvOqknrkbbrY/bK8eB9x
         z51XRFQxEL/K9kLyEIc1SaqoB1C3jvamFJZb0muE25DLPDZ6VFwGDB4ftT6AqP1xUBeO
         ZtypdBJb29omSdZ4vVzA3xSygxUvRM9FmrIVD9kKFlZhb/gDvofUSVKR0kEWAq6vS9PP
         Nbig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298332; x=1796903132;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50S820Ds430rbymsB0EVWy1E5syg/SZU/gV65u1zEPQ=;
        b=k1JnXHbbNwznYianrSS4SmBW2+IgbLLIIu8wXdpVb1L4iGrRPhkxJ+fENMwrfgpdaB
         frCgq6lVeDR+xSyZBjrsTvEVsWqqAsJqVfR1dgJOyZvykzUSmwl7zT4GLTY03no03JW4
         Y6kko+ek29Zs4bx9LNm/5kkSKUdBHfxF5zfL+3r8JJ8sPpEvRKv2AanwRRhahnSj1rd8
         eNE5uWWfT85eotQp3U4vN3pED0zzg84MJozlOQfL/p8hi8aXhpA4p6u2GE859+EofUwf
         yYDiIbWxibzg/bujV37RvBijcIb7lNja8c2bmkj48I8JpRI02xAAgECcVRIhSzhMSBMi
         AuIw==
X-Forwarded-Encrypted: i=1; AL+hErEmo4kbKkto3FWxBlNOldyXipb4gmldvNt53bxlBkApzstCaZlYV/l/hVL8FPpzH+uca3s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LM1epRu8cehCn7McGJDXyZ590DO1xe96OrxJDYfSCB+7QKn2S
	6S9lS4BGpT0xl39NuiXox+5Uh/g+1IgoRJ6vRbXbaBdt+Sq6tcATwP4Q/27aon8GKk9WU+t/EpJ
	xHvshxwfyDmHT81GN0owenJ8pG4Ut2AI=
X-Gm-Gg: AZFdTZc8gEgdma5JHq/Rt82wG5dgEPgVBgpVC0/bQjvYH3m1fRd7nRYPt1AFBXspPZQ
	JzmRlP1vwMHCQmlkdULCoYswh7XQ5K79DxyzDnLktdgp+HNz7bT8mlC6WpYT53VZgfzg9VGunUa
	FlY6Bc1Qi9mciS+NwzAcgd4REJOQ4tj0nsWqMAhjglEa/01kLEy5ajzMa0fuERysmvOHqYL9D0+
	VPfuPnmaymye1JtqPH3dhzrlbK4Uv3oz0ZH5LDIVKzOZX9RXieFF8juaxG+3DQYR1JS4SXoo5mg
	Dz8UPpqSZtfRyXWwNPmvzS/f2ViLIuINZvBn1cPYfwoDWTfQfdFpKktnYB1/ENUpQYSf24RCHWp
	vMm/lrCayCk/l4YJkJMqdYG6NWCPXA0R28O9IfVxxWSgc9RtIeaHTqOBotgCmm39SxEY3hQ==
X-Received: by 2002:a05:6808:4f4c:b0:4f2:ac42:656b with SMTP id
 5614622812f47-57a06d1a84cmr49501333b6e.7.1796298331895; Thu, 03 Dec 2026
 03:45:31 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203061215.487858-1-amaan.cheval@gmail.com> <axFOYGzs9ZII4aGs@boxer>
In-Reply-To: <axFOYGzs9ZII4aGs@boxer>
From: Amaan Cheval <amaan.cheval@gmail.com>
Date: Thu, 3 Dec 2026 17:15:19 +0530
X-Gm-Features: Aa3M54pRWcxQGVhDpet4asxum5ILtzEF32SBQSJGQ7204jGcNWIxLN9bvNEImXc
Message-ID: <CAG+wEg1CeCb61Ze=6CdtbQ-4Jd6847XikUZUdy7jhW6M-ASaFA@mail.gmail.com>
Subject: Re: [PATCH net 0/2] gve: fix XDP program and XSK pool removal after a
 config change
To: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Cc: netdev@vger.kernel.org, joshwash@google.com, hramamurthy@google.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net, 
	hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me, 
	bpf@vger.kernel.org, willemb@google.com, jeroendb@google.com, 
	pkaligineedi@google.com, nktgrg@google.com, jordanrhee@google.com, 
	przemyslaw.kitszel@intel.com, debarghyak@google.com, treapking@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:41=E2=80=AFPM Maciej Fijalkowski
<maciej.fijalkowski@intel.com> wrote:
>
> On Thu, Dec 03, 2026 at 11:42:13AM +0530, Amaan Cheval wrote:
> > gve checks that the device configuration supports XDP on every ndo_bpf
> > call, including the ones that remove a program or disable an AF_XDP
> > zero-copy pool. Once the MTU has been raised past the XDP limit, remova=
l
> > is refused, which the core does not expect: netlink removal fails, and =
a
> > bpf_link release leaves the program running in the driver.
> >
> > Patch 1 runs the check only when a program is installed or a pool is
> > enabled. The bug was reproduced and the
> > fix tested on gVNIC in GQI-QPL mode (GCE n2-standard-4) on net and, as
> > a backport, on Debian 13's 6.12.117, and in DQO-RDA mode
> > (c3-standard-4) on net; reproduce.sh is at
> > https://github.com/AmaanC/sticky-xdp
> > The results on net were taken with both patches applied; patch 2 does
> > not touch the removal paths. The 6.12.117 backport had patch 1 alone.
> >
> > Patch 2 fixes a separate problem on the line patch 1 moves: the pool
> > path passes an extack that is not valid for XDP_SETUP_XSK_POOL. It is
> > latent with CONFIG_INIT_STACK_ALL_ZERO and was reproduced on a kernel
> > built with CONFIG_INIT_STACK_ALL_PATTERN.
> >
> > Other drivers avoid the first problem by running their checks only when
> > a program is installed (mlx5, ice, veth), and by refusing an MTU change
> > that an attached program cannot handle (those three, and i40e, ixgbe,
> > igc). gve already refuses HW-GRO, header split and RX buffer size
> > changes, and queue count changes that XDP cannot use, while a program i=
s
> > attached, but not an MTU change, and those guards do not cover a
> > zero-copy pool that was enabled without a program: raising the queue
> > counts then makes the pool disable fail in the same way. This series
> > makes gve run its check only on install and pool enable, so that
> > removal no longer depends on the configuration passing the XDP check.
> >
> > Not changed by this series: gve still lets the MTU be raised past the
> > XDP limit while a program is attached, and the GQI receive path runs
> > the program only on frames that fit one buffer, so larger frames would
> > reach the stack without it. That is a separate problem.
> >
> > A removal can also still fail if gve cannot rebuild its queues in
> > gve_adjust_config(), reached from gve_set_xdp(); that takes an
> > allocation or device failure, not a configuration change, and is not
> > addressed here.
> >
> > Also not changed, both found by reading the code during review of this
> > series and not reproduced:
> > - gve_xsk_pool_disable() unmaps the pool before it stops the queue, so
> >   a receive poll that is still running can use a pool whose device
> >   pointer has been cleared. That needs a separate fix.
> > - xp_assign_dev() and xp_disable_drv_zc() pass drivers an on-stack
> >   struct netdev_bpf that is not zeroed, and idpf_xsk_pool_setup() also
> >   reads extack from it. Zeroing it in the core would cover every
> >   driver; patch 2 fixes gve on its own and does not depend on that.
>
> Please let us go with core fix if you have identified such an issue
> instead of addressing this on every vulnerable driver now...
>

Makes sense, I'll respin patch 2 with the zero-initialisation in xp_assign_=
dev()
and xp_disable_drv_zc() for the core fix instead of gve driver specifically=
.

Thank you, Maciej!

pw-bot: changes-requested

> >
> > Both were found with the help of an AI coding assistant, used
> > interactively to read the driver and the XDP core, write the
> > reproducers and run the tests; details are in each patch.
> >
> > Amaan Cheval (2):
> >   gve: do not verify the XDP configuration on program or pool removal
> >   gve: do not pass extack to the XDP check on XSK pool setup
> >
> >  drivers/net/ethernet/google/gve/gve_main.c | 23 ++++++++++++++++------
> >  1 file changed, 17 insertions(+), 6 deletions(-)
> >
> >
> > base-commit: ef3e21c61baa74e39a49b75318bd4541562ec43f
> > --
> > 2.47.3
> >
> >
