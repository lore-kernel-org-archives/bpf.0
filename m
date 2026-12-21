Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797876452;
	b=ws2klSodqRhdPAIXxmBH8g848rfL5lDnLs8gRljxYJSpAHFuPpkZbNYkLKV8E3t6alwk
	 anKc0vVtOINAVzcvFCJ2j+BDTE4N+qPPPvNNlVLQ54vc/Xqski0TjXe2p/cbCwc6WdqIJ
	 7pFgN3PCuD6Zkgdb3kp0+3RB3IfYOoluD2TLWgb7AItpv8oN1i65+DTOhXnc2BbN3A9cD
	 Z1h8/84XKGNgAbxbcJMxdQVlkjNZDYCjnVMhrCLFA8NGiaztvL6J/+/V8GBkvVqDSMpV+
	 zaBXUPoF5Arabu3JeixcFXvCO3pdaQHjTmoTzYnr1l65TZX/6mNeF7KfMwgD3ujmegw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=R0GwK5la2jaanSiXltikBC7Eu24PaM0iBXw5/CSjFhw=;
	b=O/2zl+YJyWc5kZ4KoVHJMyvKagRctSTfc4lBy4v0wkxvrlBIA7qVuegLJURtbir3Pc2u
	 OqaPqD0kNFNHx9sz86MC7E6sbPUn0hncX6Mfp9L+XhM2M4YPrQQXYHTFC85tiZREYrZd8
	 CwNEWok8rM2GiqfaIAIFw+HO0hAnebt1JRum04VJbL2q83DPytWP+d06aX8LoeZZbVHfX
	 cXVdiDyxVM/vijXCX9gqqNknCXZtBIfYhht0/D6y4lx2+QV8Vo6F6g5qF8Vnk//DcTU9x
	 w9upQERvZIyQQIr7L19uQryvlppWB+CLTYZu14IIHQCdrZFSU9nDN53qc6J+WXH++3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Lah3CNTj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A407E606A673
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 18:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A407E606A673
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Lah3CNTj
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f557f9bbceso250345ad.2
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 10:07:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797876451; cv=none;
        d=google.com; s=arc-20260327;
        b=RlG+ct+qxqTRLnKAqBL5WcuOp9mHH1MCgHgtnYxUtllZTB/k2E00+sw0FBa32/ETKe
         i1D2XylcVv5n9xCjlARDOYlihK8xJa3qapmFkHYqr2gIeMo1UdPDo3JHWrblkY4KK8pt
         9tO6T/ljxFenJgak+Egu4769LvijvILdFXqF145Bk0PWlyGT9YHeLfJOhpWDSR+s8un0
         XYuwqJMv6zoSvAqb6mbzSLm++xEEnSc6vutr0Yipy5h7e3FRA8dXQzdUzsdKwXsZUGdq
         nSA9DWrj3F8jV9unFZ5MTrDeZLHIHZ3NvxlR/Gh5lgw8amHDTPTiYJfk9nhj/AQc1dKj
         f0Nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R0GwK5la2jaanSiXltikBC7Eu24PaM0iBXw5/CSjFhw=;
        fh=1bnLIX1KMbcywmDtcJSYlFsu/l7l+6XGyNVm/0uxNyI=;
        b=dJZkC0LkHfrSbbsO8RxhSv5Y6P9uPMrG+juOIf8TWxGAFlFJUkU8pw1FH2f83o1+at
         ZW+Pn+swFBzIJPaYxTCeSmbwljvmVsPBYbkn9qVTGX0DTOvblXrV9Y6EJlZ1tRCYSyJg
         s9d+e9UBlvhno5qoxF5vkTknc28d5gmjex88IqhqRTsAu233ik95uHAilVtGL+4/NMNG
         N7bRRxWiw9bvEAF0TXAEP4L6HxLd41QrBZWViXaXIo9KfKhxDS/qT7C4RBOqjIsAD6i9
         K4gCaWM2Q5hhZ98qNutHb12tzRopwRp2rAIE7B5ZIm2dmFyiptFMlhDNTgodR2JM+mXy
         wwBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797876451; x=1798481251; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R0GwK5la2jaanSiXltikBC7Eu24PaM0iBXw5/CSjFhw=;
        b=Lah3CNTju1njVk5Otkz2Z7EEukBG0UBip9W4c/8DycwmaEXlNAbHBNmvql9On4iKHo
         rXA01VZ4mRSguMmYEQOxIHkvkjlnxU4au2uM26NjW+8Hbyx4yDTeFDXfGjfjffkOnIsd
         AxTdCPYR6YVky8QwmcYBR06oNbZwZ6VY0fxw1RmCW700ObIid44HpJnE0f23636MkP7+
         Duek/qkr1adAjFM4PD7mNuHJjXH4LvncR9R9GKfYELglUSGNpkvzcoDDO9/rzYK5+27G
         kUEclB7libs0UKGVv8M4j/J8ilr5YSGArR0YKqGBbnLB0/CNQbVqBi++4IpiuxLMWTwB
         l/yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876451; x=1798481251;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R0GwK5la2jaanSiXltikBC7Eu24PaM0iBXw5/CSjFhw=;
        b=WJV8ObePoqVhCjuPxC4fOVA37wODZ531sXS84hCH5EHvhv525YmIQkgAQK9i+ffkMf
         T1ml2xjBbUFzNVWOWtoBkGGJX4sLpUHAN1XJIfsu3j8raPngzxe9N5hype/AE1upmfB2
         NCDK01I5MGROHNswED+8ppoDHq/m2Fn4c2hm42KuWd6/poaJSALGagu9kztKlzBYEDij
         CPXcPO6Bg0Etb+5lyKJtvsrefIT/Jtod2OFT0iS5t7RWBDGWlIkplOu59vXqT9Z3UKN3
         LH00POKqVCUWkHQDsviB9/oaXyU7T/Y7uIR1LNkqAGdqM84mx72iOh6i4VnrLBYAv0k4
         RhGw==
X-Forwarded-Encrypted: i=1; AL+hErHTsk9tV0SDsghkjPTjSks5nIIVgQe3spkcP9o3YqFDAHHw/i8WfiD0dbu02hMOq4nXcpg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtv0rLHA3QB9w9cFgBgvFUwQqQPhGknuGcFGL+dd98HbmpetiS
	ySkemap3GPU8F7gNj1ALnz2T+jTxel8HdvkDoU6J3O6Aygz/IaSh8/e6wdZf6i1kT9yhWmT5bXw
	DiRPsrS8HHK6cFOnEQNy1pz0sI96DEpdHB5aVpBMVYEWxz3igReEkgFTF
X-Gm-Gg: AZFdTZczOcdznO7Dfa0TCmJEJYLGYfBcXLldrhKkImumSeD4vDbjHpuh8s7PFQPlnh5
	abzlV6Jneam+sGaEGGTwB2zTPbmZ2qHkd5TLUNe0mRHXAhhIwsc2a4EpzfYeOt6LPvenjdqYfo8
	bGcq2M3caf7HNroAry4QztnzL2OWw46r9TAfDulSZUjOUHp3TIZlIFqUcHhFcN19/wRxmo3kxHi
	nsbngqVpVlr4QojSk+JRrmnFBkBguK3Hoa1tzHe9ibVrU71nUiG/bYcYjNSm11LOKNUlcIVbdnK
	tp7DnMpjGSJqkaW+hvqiNsaNI3AmS0k7ThJ+D5gYP3CreSRNP6J3+Jv76/u9tnRgWtpCEOkoGVu
	I1zKAtGKASsBH+I0F6KElzXBmKlcjCrhfj+f8jswSEkRxfKH+cNMy2gUO4gOvPoQAuNJ8AunDSL
	aNqmS8A7isCE1ZJIeFvXy0qN8NVHT10HJdpDaWG8iJEe0BNUUb7p71SNGXnOvaDd9pMP4EgtI=
X-Received: by 2002:a17:90b:3d84:b0:3b5:29e:11a8 with SMTP id
 98e67ed59e1d1-3b9b654291fmr5516636a91.8.1797876450607; Mon, 21 Dec 2026
 10:07:30 -0800 (PST)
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
 <CAHC9VhR=nDNKhGs8zJb1aR+7WUXKb+vdcwKAkUxJhRFuiUkCNA@mail.gmail.com>
 <CAHC9VhSAZakZQjppT9ki75fgzMn5RfE+WFh+jREJU28kNa+g_g@mail.gmail.com>
 <axwoL9x/q2WJSkvN@hallyn.com> <CAHC9VhTV=HD4sOb1YhAJ6Q196DLYLYRUW9mc_4uo+1OyTdPFng@mail.gmail.com>
 <20261219.phepheiYa2ih@digikod.net> <CAHC9VhQz0q5i_hBAmsc7V4Pn92wnsaR7LBZfCgVAaUHyWad57A@mail.gmail.com>
 <20261221.Gie0aere7fiz@digikod.net>
In-Reply-To: <20261221.Gie0aere7fiz@digikod.net>
From: Paul Moore <paul@paul-moore.com>
Date: Mon, 21 Dec 2026 13:07:17 -0500
X-Gm-Features: Aa3M54rPldlTaDnYm_g3YtjDtZM35pkPeKwEb-YAdJvsmyWHN5cPdhLlqh_FcLg
Message-ID: <CAHC9VhTQ9kW=x0aW21nBO-ARHD28Lq+bQdUk_q7AA=w=aMzzYw@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] lsm: Add a capable_lsm hook for capabilities
 guarding an LSM's policy
To: =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>
Cc: "Serge E. Hallyn" <serge@hallyn.com>, Casey Schaufler <casey@schaufler-ca.com>, 
	Georgia Garcia <georgia.garcia@canonical.com>, =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	James Morris <jmorris@namei.org>, John Johansen <john.johansen@canonical.com>, 
	=?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, Christian Brauner <brauner@kernel.org>, 
	KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, apparmor@lists.ubuntu.com, 
	bpf@vger.kernel.org, kernel-team@cloudflare.com, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 9:34=E2=80=AFAM Micka=C3=ABl Sala=C3=BCn <mic@digik=
od.net> wrote:
> On Sun, Dec 20, 2026 at 12:23:14PM -0500, Paul Moore wrote:
> > On Sat, Dec 19, 2026 at 5:34=E2=80=AFPM Micka=C3=ABl Sala=C3=BCn <mic@d=
igikod.net> wrote:
> > > On Sun, Dec 13, 2026 at 10:14:05PM -0500, Paul Moore wrote:
> > > > On Fri, Dec 11, 2026 at 11:43=E2=80=AFAM Serge E. Hallyn <serge@hal=
lyn.com> wrote:
> > > > > On Fri, Dec 11, 2026 at 10:54:39AM -0500, Paul Moore wrote:
> > > > > > On Fri, Dec 11, 2026 at 10:47=E2=80=AFAM Paul Moore <paul@paul-=
moore.com> wrote:
> > > > > > > On Tue, Nov 17, 2026 at 5:18=E2=80=AFAM Micka=C3=ABl Sala=C3=
=BCn <mic@digikod.net> wrote:
> > > > > > > >
> > > > > > > > AppArmor, Smack and SELinux check the capabilities that gua=
rd their own
> > > > > > > > policy (e.g. CAP_MAC_ADMIN, CAP_MAC_OVERRIDE, or CAP_SYS_PT=
RACE for
> > > > > > > > Smack's ptrace rule) with cap_capable(), usually followed b=
y their own
> > > > > > > > internal check.  They use cap_capable() instead of capable(=
) on purpose:
> > > > > > > > other stacked LSMs should not have to authorize these capab=
ilities,
> > > > > > > > which may mean something else for their security model.  Th=
is also hides
> > > > > > > > these capability uses from LSMs that restrict capability us=
e in general:
> > > > > > > > a Landlock domain that denies CAP_MAC_ADMIN does not preven=
t a process
> > > > > > > > from managing AppArmor policy.
> > > > > > > >
> > > > > > > > Add security_capable_lsm() for these checks, and a capable_=
lsm hook that
> > > > > > > > it calls after cap_capable().  Only LSMs that implement thi=
s new hook
> > > > > > > > see these checks, so LSMs that only implement the capable h=
ook are still
> > > > > > > > not asked about another LSM's policy, and the calling LSM's=
 own capable
> > > > > > > > hook is not called.  The hook gets the LSM_ID_* of the LSM =
whose policy
> > > > > > > > the capability guards, so that BPF LSM programs can tell th=
ese checks
> > > > > > > > apart, and so that an LSM calling the helper can recognize =
its own
> > > > > > > > checks.  Landlock implements this hook in the next commit.
> > > > > > > >
> > > > > > > > The new hook changes nothing for current users of the capab=
le hook, and
> > > > > > > > only adds a new BPF LSM attach point.  Calling every capabl=
e hook except
> > > > > > > > the caller's would not keep this property: BPF LSM programs=
 attached to
> > > > > > > > the capable hook would start seeing, and could deny, these =
checks after
> > > > > > > > a kernel update, and the other MAC LSMs would be asked abou=
t another
> > > > > > > > LSM's policy again.  A new CAP_OPT_* flag for these checks =
would have
> > > > > > > > the same effect on BPF LSM programs, and would require ever=
y MAC LSM to
> > > > > > > > explicitly ignore the flagged checks.
> > > > > > > >
> > > > > > > > Cc: Casey Schaufler <casey@schaufler-ca.com>
> > > > > > > > Cc: G=C3=BCnther Noack <gnoack@google.com>
> > > > > > > > Cc: John Johansen <john.johansen@canonical.com>
> > > > > > > > Cc: KP Singh <kpsingh@kernel.org>
> > > > > > > > Cc: Matt Bobrowski <matt@bobrowski.net>
> > > > > > > > Cc: Paul Moore <paul@paul-moore.com>
> > > > > > > > Cc: Serge Hallyn <serge@hallyn.com>
> > > > > > > > Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> > > > > > > > Signed-off-by: Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>
> > > > > > > > ---
> > > > > > > >  include/linux/lsm_hook_defs.h |  2 ++
> > > > > > > >  include/linux/security.h      |  9 +++++++
> > > > > > > >  security/security.c           | 47 +++++++++++++++++++++++=
++++++++++++
> > > > > > > >  3 files changed, 58 insertions(+)
> > > > > > >
> > > > > > > My apologies, you had a couple of patchsets in flight with si=
milar
> > > > > > > names and when I was clearing out my review queue I mistakenl=
y thought
> > > > > > > this was superseeded by the patchset below (based solely on t=
he name).
> > > > > > > I'll try to get to this today, this weekend, or early next we=
ek.
> > > > > > >
> > > > > > > https://lore.kernel.org/linux-security-module/20261118145217.=
2551053-1-mic@digikod.net
> > > > > >
> > > > > > I'm quickly skimming the code and descriptions and I thought I =
would
> > > > > > put this out for a quick sanity check: this patchset allows any=
 LSM
> > > > > > that registers a security_capable_lsm() to enforce policy on ot=
her
> > > > > > LSMs when those LSMs call security_capable_lsm()?  Is that corr=
ect?
> > > > >
> > > > > Yes.
> > > > >
> > > > > I was wondering whether there would be objections on those ground=
s.  But
> > > > > it's what landmark needs (well, wants).
> > > >
> > > > Yeah, to be honest I'm kinda surprised this was even proposed, but =
I
> > > > guess it doesn't hurt to toss an idea out to see if there is any
> > > > interest.  However, in this particular case I'm not convinced the n=
ew
> > > > security_capable_lsm() hook has much value as it is currently
> > > > implemented (patch 1/6), and I don't want to change the CAP_MAC_ADM=
IN
> > > > behavior in SELinux at this moment (patch 5/6).
> > > >
> > > > Looking at patch 1/6 and patch 2/6, we see that security_capable_ls=
m()
> > > > is being introduced as a way of enforcing a capability check on a
> > > > specific LSM.  Unfortunately, the only LSM to register a callback i=
n
> > > > this patchset is Landlock, and it ignores the LSM parameter, removi=
ng
> > > > the only thing that makes this hook unique, effectively turning thi=
s
> > > > into another security_capable() hook.  This is not a very convincin=
g
> > > > argument for the new hook.
> > >
> > > The reason for the separate hook is to preserve what the existing
> > > capable hook sees. These call sites deliberately use cap_capable() so
> > > that existing capable consumers aren't asked to authorize capability
> > > checks that guard another LSM's policy. Changing the call sites to
> > > security_capable() would expose these checks to those consumers,
> > > including existing BPF LSM programs. The separate hook keeps the
> > > commoncap check and lets interested consumers opt in.
> > >
> > > Landlock applies the same restriction in both hooks, but the distinct=
ion
> > > is which consumers are called, not how Landlock decides. Landlock
> > > doesn't need the LSM ID, and I'd leave it out unless there's a concre=
te
> > > use for it.
> >
> > There is no practical distinction in this patchset, and the argument
> > that this new hook is different from the existing security_capable()
> > hook simply because no other LSMs (currently) provide a callback
> > implementation is tenuous at best.
>
> Does that mean that you're ok to just use the security_capable() hook?

Please re-read my response from December 13th where I said the following:

"If Landlock wants to enforce [spello fixed] capability restrictions
on other LSMs, LSMs that have explicitly avoided this in the past, I
think Landlock first needs to convince those other LSMs to use
security_capable()."

> How would current LSMs handle their own capability checks?

That is up to the individual LSMs.

> > > > Even if Landlock incorporated the specified LSM into the capability
> > > > check, I'm not convinced this is a good idea, or even in keeping wi=
th
> > > > the basic concept of capabilities.  If Landlock wants to enfoce
> > > > capability restrictions on other LSMs, LSMs that have explicitly
> > > > avoided this in the past, I think Landlock first needs to convince
> > > > those other LSMs to use security_capable().
> > >
> > > Wherever the kernel checks a task's capability to authorize an
> > > operation, that check should be subject to LSM mediation. That includ=
es
> > > checks made by SELinux. A direct call to cap_capable() checks the
> > > capability without invoking the LSM capability hooks, so other stacke=
d
> > > LSMs cannot deny that capability use at this call site.
> > >
> > > In the SELinux case, Landlock would enforce the task's restriction on
> > > using CAP_MAC_ADMIN, not decide what a security context means or
> > > whether SELinux policy allows the operation. SELinux would still make
> > > its own policy decision. I'd keep SELinux in scope for the design
> > > discussion: the goal is to mediate the task's use of the capability
> > > without changing what existing capable consumers see or how SELinux
> > > makes its own policy decision.
> >
> > As I mentioned in my last response, I see no reason to change the
> > existing SELinux behavior.
>
> Do you think SELinux is special wrt capability checks?

I think every LSM is allowed its own security model.

> Why do you think SELinux behavior would be changed with this series?

I read the patchset.

--=20
paul-moore.com
