Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797004071;
	b=n2LgqtprCMvTeHc2eWe+DK0WXBGpUu6D1DSufN8DQ25DvTvsMOMb94ePPHLYhAWFdqpE
	 mB+ZMI0XAQRk4Ye5d1SA0mIC1OCmYe8dmn6h5rvlf3noNLNakbC8mAyt4rf1XFx6DTRHy
	 C5GGM92UOFu6AOTJehTpiN3bwEhocc/iW1HrzDv5LZrLpDBb/WG99+Ry7DCNLxFfZJhXP
	 t6YjlXANBtcz7eB7oVF8eVECrV3iIJcbnEm9eaPexpagZjLNV7Jfl5oBIVqNQsrYyLXFa
	 w931FE0/AHIWAjxpnxe89CQNhg9A7UaJDyergpIgvv9GjpdVQywK3lElzwdgLnZ9yuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iAZayCuqRtJF+YOZsX2Pb+o1HoGw9mrZHtx8fVOsJEQ=;
	b=NTb3fBpiSbmb2sPz+f87M8PZySKiH8LZZnip4U1fJiaah3D+uRjso8R08DPJ1/BibWNy
	 HH64i6Af3EdsepWBUqqsYn+H4u4BgV/FTevfV7O1BW25WmYJhP6WbZdNyGth3bNARsUaa
	 9LAsThnH0Z17rTGm0b6X+veswP1NhUDzUI82SW2w7rqvGAfqFUutQjvVZ76+550sqmL/y
	 /5drC6NCH5gGcT+YYIYGuKqJhRaqm3NDlRocuhVSMT596kjpQFWO4lSGeCgmFY3+rUslD
	 saSfnYGnbWqTYr5YIpgDkj87JFp9KKGXdRokmpK+lwTNUlaqg/e/fmcXSa7P8gTGOgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IxPDTmSh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6319C606A334
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 15:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6319C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IxPDTmSh
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so944905b3a.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 07:47:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797004070; cv=none;
        d=google.com; s=arc-20260327;
        b=DqwasD6wTeVBbXE1kxvoecFEmmdyBV0KRUYaDDEiVk+7mXucLvZg5CKljRjwpb1VtY
         erZZzMJd+px5EcdJTsUgV2yx3CiDCfLbFLzQfqp2pFXXMKUGOO8r5+RQhfBlq3XOSlLx
         rc/X422UhRYTr2khBdID4ASWUcIXamobR7Wv6pdEGlkuXtz4lRED51q3iUBRg5YIuXM9
         1sLyI6vITakeUa4h8CObYKHTA4OCO1pscrMkLseWqhN1IyL6ihRm3/NjeXRHr9hDTetQ
         kLB+ezjh/ehfwu39XDRizD0/Mezl8bzY9RiACjcxdlITdeji6UwNLvN0I62IuP7A4f/r
         /kEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iAZayCuqRtJF+YOZsX2Pb+o1HoGw9mrZHtx8fVOsJEQ=;
        fh=vrJRhmyaGEVIdaROnGvNbbNIFKqYzHzCGkENSeoFwb0=;
        b=W4SeJqH2jIZ3KL4QJQjp1P8mkCoaVdmezyeo0zBZV76f+TrhJVOAO6VIv30/Xv4oTf
         Wj9YqVjx3w61cMkoz7/9U3dLHyceD18YFGRbpCh2hLjqcdPhXmxwodZIRfgDOLwUUz9f
         6qzwZmpFs4KrFmsj0MpdZUBSGKMNHV9Xh3BN09Vg8ZdG5M74gNhAqNs1ZiaGvUEeLcJw
         X4CoMZ0wXMnBSp3sKc4hbsJeClA2EwS8C77za0Lk74Gh+dbrYsGKfX7EiwqNanWafW7l
         X7nPwO6dP4eUKRU3GvlMx6gOhA3GquG/cN/48GFBRbObyefWD3vu6OJgFaGdF0ZcQeJG
         E9jQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797004070; x=1797608870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iAZayCuqRtJF+YOZsX2Pb+o1HoGw9mrZHtx8fVOsJEQ=;
        b=IxPDTmShBv+GgAZQ5iVVIfaoYlEbXtl57A9mleB491YoW+luUBlaAsmfJpSMb0oB3d
         DpE8OcmPqBUP+31/YqohL0hKMpva9ij6i8PLWs06COGpuxu1QmgR1KuXpcE8M9ZyOrHH
         5fss6wHWvgTLUccG3FRoLHhqu6dSLBA6poNAnaJGP145f3J16bVC0jjaOTzJoW5IsQTw
         ejZvEjuJOW/EFTiqBIuucJwsw9JhP62e3wwiYFAl2oKiKVDrQ3KnZLkoTn97lSVs4H6D
         bZY1oOc17nTkdXiXK0Z4gsv3CF9/nlb/UFpfP2WR5NEfZ/ugFKNMU2CBjkixrWmNfCPr
         ynOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004070; x=1797608870;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iAZayCuqRtJF+YOZsX2Pb+o1HoGw9mrZHtx8fVOsJEQ=;
        b=E0wekq8fDHaoBYo+Bsot3oU8H5czJRKLqXNm4U9Qff/qlaLYOyuylyjap/Cq72b/Dt
         ecZ/tjYZGj9xQLpQxKhhAZ++/zq+LKpVqd1R/UPx9gl8dOVhWuAXU+PqsAhbHrgl4tYx
         V5AkuG39tGgBi3TKSAiPAoF4861uInyyt6rcPPAiyJ5nLGITOyCgNGvCLhB1lghCQvrh
         gNNEN9yPPSWGzwq8J7eg8vbcazgJOjlDEGW1ZyDEYYwJqlvgoHd8PVH/cBinuR3ZWbN3
         QCpfYGxv8X00ME4VMZkJlh+vYbZGcIeEdXjulBuaRHvowskgPbpemG6vAqFof92GTBoq
         QyHQ==
X-Forwarded-Encrypted: i=1; AL+hErGQlplqpJGSOQMcU/EyG0V0UK2GmnAZPNS09OhnCwucH1kQ1UV4URli/Q3ZUJq/zjIoqmw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpp1ePXKUeNw1eugYIET8VQK5x0wrbrJwivki2Cev8cBz1EMPn
	4NVYL+tCYG1eLyzDqLHeF0qk5e6SuRnrNRFZmEA2e2xAMPiOsjjspQJDAu4pwZZ/2aCEu68CpUk
	pJH07fRduer0SyCdTaLvpEMP8066gST0ki+1IoQK6
X-Gm-Gg: AZFdTZeNm5H3+f6BLvHMOG57nS+YuhCB6kJIOMtmdskKVPVm/me+hGHC8MnOMhUE9oG
	gYLCJjIvh6Zga6LdEbqxRSr/kfLezXeLurEUj5f3nmwBNrBmEqrqtfh+5qcoMZfF9567fYqlNrL
	wo4FYueeRY/Uk/QfBiX0fcBiyye3eLhyjSdW9q7FER8aTnN/DUVzPaK8ML7IN4bpRzAAANXt6oT
	juHs2wTldx7AHy4bBRdiaFhGQf/y9jijSHjc/3Q/gnoMvzcMKyfRBCbZsDXMg/dpn2Tl1gYPtaC
	ZzsSszJKrmBAqWEhN1h4VvGNgOoNESgu483LUGPnbBrPNlQBU7qL30AoziQf5aTV8pBnIXHEi+8
	y68zpNPiBsSFVRQWe4BDuleUIO8QAUd8eMjyxGjZIupSNT2B7Gk/X+NNi7pp7KfMb1UQU
X-Received: by 2002:a17:90b:4e86:b0:3b8:4e7c:ad7c with SMTP id
 98e67ed59e1d1-3b8ba80dae5mr2424124a91.33.1797004070455; Fri, 11 Dec 2026
 07:47:50 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117101845.2523770-1-mic@digikod.net> <20261117101845.2523770-2-mic@digikod.net>
In-Reply-To: <20261117101845.2523770-2-mic@digikod.net>
From: Paul Moore <paul@paul-moore.com>
Date: Fri, 11 Dec 2026 10:47:38 -0500
X-Gm-Features: Aa3M54pSaEM3sO4FW6rFY4WC4yu50Ga0-mLL2htDWfsC3VHvWhGDakFkI5vf2G4
Message-ID: <CAHC9VhR=nDNKhGs8zJb1aR+7WUXKb+vdcwKAkUxJhRFuiUkCNA@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] lsm: Add a capable_lsm hook for capabilities
 guarding an LSM's policy
To: =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>
Cc: Casey Schaufler <casey@schaufler-ca.com>, Georgia Garcia <georgia.garcia@canonical.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	James Morris <jmorris@namei.org>, John Johansen <john.johansen@canonical.com>, 
	=?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Serge Hallyn <serge@hallyn.com>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Christian Brauner <brauner@kernel.org>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, apparmor@lists.ubuntu.com, bpf@vger.kernel.org, 
	kernel-team@cloudflare.com, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 5:18=E2=80=AFAM Micka=C3=ABl Sala=C3=BCn <mic@digik=
od.net> wrote:
>
> AppArmor, Smack and SELinux check the capabilities that guard their own
> policy (e.g. CAP_MAC_ADMIN, CAP_MAC_OVERRIDE, or CAP_SYS_PTRACE for
> Smack's ptrace rule) with cap_capable(), usually followed by their own
> internal check.  They use cap_capable() instead of capable() on purpose:
> other stacked LSMs should not have to authorize these capabilities,
> which may mean something else for their security model.  This also hides
> these capability uses from LSMs that restrict capability use in general:
> a Landlock domain that denies CAP_MAC_ADMIN does not prevent a process
> from managing AppArmor policy.
>
> Add security_capable_lsm() for these checks, and a capable_lsm hook that
> it calls after cap_capable().  Only LSMs that implement this new hook
> see these checks, so LSMs that only implement the capable hook are still
> not asked about another LSM's policy, and the calling LSM's own capable
> hook is not called.  The hook gets the LSM_ID_* of the LSM whose policy
> the capability guards, so that BPF LSM programs can tell these checks
> apart, and so that an LSM calling the helper can recognize its own
> checks.  Landlock implements this hook in the next commit.
>
> The new hook changes nothing for current users of the capable hook, and
> only adds a new BPF LSM attach point.  Calling every capable hook except
> the caller's would not keep this property: BPF LSM programs attached to
> the capable hook would start seeing, and could deny, these checks after
> a kernel update, and the other MAC LSMs would be asked about another
> LSM's policy again.  A new CAP_OPT_* flag for these checks would have
> the same effect on BPF LSM programs, and would require every MAC LSM to
> explicitly ignore the flagged checks.
>
> Cc: Casey Schaufler <casey@schaufler-ca.com>
> Cc: G=C3=BCnther Noack <gnoack@google.com>
> Cc: John Johansen <john.johansen@canonical.com>
> Cc: KP Singh <kpsingh@kernel.org>
> Cc: Matt Bobrowski <matt@bobrowski.net>
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: Serge Hallyn <serge@hallyn.com>
> Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> Signed-off-by: Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>
> ---
>  include/linux/lsm_hook_defs.h |  2 ++
>  include/linux/security.h      |  9 +++++++
>  security/security.c           | 47 +++++++++++++++++++++++++++++++++++
>  3 files changed, 58 insertions(+)

My apologies, you had a couple of patchsets in flight with similar
names and when I was clearing out my review queue I mistakenly thought
this was superseeded by the patchset below (based solely on the name).
I'll try to get to this today, this weekend, or early next week.

https://lore.kernel.org/linux-security-module/20261118145217.2551053-1-mic@=
digikod.net

--=20
paul-moore.com
