Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797787407;
	b=KOl1DyHH8xjZNtjNFbJdAEUqLoEaGvOsofF/TmQWkfTMgaPAf56FUZGbFFc1uqtaNlgO
	 JdOuGKIS/d7iheltkvzbZpOQGU5jK9+M8odTTo7y1oTGNB0T9tOKaKakWoodby5bpnh6w
	 JXAjZM0RtYdiAwNyXz4zkrMPJN9LaqNzl3oDCop9MvkC5LOrbYiulr2tDS3b4HpT98n6A
	 MMKcQQn1hdR1cEbJnAVbweXS1HTh9DwCRMnNKSwpP4lBtk2Y0A7UYB2jzIQSlmEShLyaG
	 zDSfTA3tJzg5igbi1SA392wUMurQM0ozfSTiPY6C49CjQUKzL0qZqoSCAau7lZjk7Qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GA0Jc7zFIyjeFdXFpZsN6omUNMtjf80MwuGuOHOrfvQ=;
	b=Kybe3Krm3ie+Mpnm+AflKVF8bVgctdg0vBKLLOsE/bxdlO7ZL+ZvBfJLMklM6qHnZOmO
	 9gqieVlIeiU8m633Qhbvah5Ac4cJTZSsO+3nUxfiVDIUJPkozDK0V/frvXe6RmDJ0MLFX
	 4LGdP+GgyjWqx9t+50pd0cppNqUJe/4fyPJa+ysWI5rTNL41T5AXT/CbGQaodODRh7qdF
	 JRQEToFQH2H0pNqnCN6HFaQDg0k6y9DF2cCxWC1HFp6AGugPmUw4m1PdbI3+M4uYsD8Z6
	 XuYq3bEL97a6Y/8uSa1lBgDC1oZ0HuunDwKVPWeUXPqzPcvGy4DxPLDL3pfOtZQ5cKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OgA0ceUv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45477606A33B
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 17:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45477606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OgA0ceUv
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bb7f66702fso87503a91.2
        for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 09:23:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797787406; cv=none;
        d=google.com; s=arc-20260327;
        b=BJO/z5AEgT4SwOUnTIK9eyjtCYSfhntRlzLGeiea60M5eLIPLfhLWyRzMIGEn3mL/L
         ESEwplOqY+NM86umFzVyNsQqQgGJf3XEBbs6xm3WYlyio5aLFxE2L/jwy24XWcCWTK1I
         pGbl4sV0iUvKFVDoXGAUJ2h6ht8U3JRiYF05gyJO1nfuf79bdWT2QGoNqnNvhPPF6FoB
         JnAV1n7f2/JsT7M45nG2e87b9s4b88n15SoE+WkkY5y1Ke7cIWzoKNmuEGzsp1Cpk/Qu
         AmEnCoNvvYNFjBUfvN5g/GoxbnFFgHf2nG1xaeJiZbpYoo3Td04zVvuCmnBT1Hq9pJPV
         R1mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GA0Jc7zFIyjeFdXFpZsN6omUNMtjf80MwuGuOHOrfvQ=;
        fh=QveLj126xgJynQ/dcUI0WGiC519kAE2ckAYA+mvp/GU=;
        b=Scwk3Q5SIHtLvuATCWQmfb1/oi8c8wRpdX4Hnh9ho5UCPV9oIycDyujitvX4ILMmVi
         XvugxSVbWhOEOxpssABRTerD61zQNKTiuioW/dTkUoAmt9WvsIRSCiptiVR25A0UiJrX
         VeV2mXYFXFV+e1JXX97A1yXO5bhELKXorRbSLl6I9QAnnl0F+YXqlXTr6tgJaAi4ki3M
         sBEEvXFpvzBlZkCwdI5uCq1L+mBkNgcVIJzwWD1NDzOMhX+2uUAr6mqf8SGdeI0cJikW
         4x43pfoNAzLC3t4CK0frt+jumj3eR7gdhhwprVoQnuB/EpCPNKQQKALERJYXWC7wOJRn
         Iy4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797787406; x=1798392206; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GA0Jc7zFIyjeFdXFpZsN6omUNMtjf80MwuGuOHOrfvQ=;
        b=OgA0ceUv0oSJir4qVZxpPC1vWPv7BDryNaY8LeIcauJk63RmWbJQPGGkwsSeHYQ7jg
         1ALgfp5yyFpAd8cyBY+SVSkKbGKdYvwVugrrdhiGcg3xSZQA6/ICUVRCOhVTq8nVpsu0
         w3L0KGUOQ7UEzqB5ch49LEaDgBfvDn9ue/H1H6aQ2BaZYP4lODvgqndyNOBSTcJZBHpm
         3DljAPMtDZSAQ//QiJKxBkkGHX1vniqLaYt203ZzMU0bvNm9uSu1cPT2SeoUGY8a7NG5
         f7t2NwEEGlg79zchNhNL6v86PFMKeUpbFxzf+BkIVvVChaGeNCMO9PZOcP4W/s82VTve
         lXFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787406; x=1798392206;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GA0Jc7zFIyjeFdXFpZsN6omUNMtjf80MwuGuOHOrfvQ=;
        b=OiHxowsnAZ2htiKanNtpeN6gZDoJxroDi2KzbA6u1mr2OBD2VsCxxOiODA9UqNUk0z
         5eGrIei+LkbWYehj5SgehKa5xoHT6kLt6Ma8H1hJoGtwf57s9N7i2ahFq2lFLOyWQYVA
         BHMDm18w0+LsXWnmB0zHdceJeASmT0HF+VR6ySF5d0E2nR2VD4vVixalm4NI40fS8BaK
         5sjrtRIxYJNTdYaqq9Ej1a3yGcN8gaQ/AmVabv0DM8XmIi/f/pBiSadtF5vB/NctD2BG
         GAzlr26T49rzPer17uFm++ubigb9fd7TIVzgBYNyH3H8+VKj1K4t1lVLhLG7nc+7CnFS
         aU5A==
X-Forwarded-Encrypted: i=1; AL+hErFbuN2zf7+PeInOe27W/B0Sro6udoEVkO72R/tUaSx4lmbsLnWNShIKbvRg1ATeKGZpGB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEB+VzTc/YP1xu0a8RR4w1SopNYX+wjuSPOMq058TSPLw1hMMUc
	18JpSOqhh44hgfBHCdcEEk+Jy6Uj2i/7h9onr3DwXKyWEryf7zDq/JHQc+oBIASFqxKoJUipgoo
	p/Y2gSjxwbD0jlWHDmkII9yH7qCGdSj4xqcAjzvep
X-Gm-Gg: AZFdTZegEtERg6ljtZlwY5ryCGN12/5y943gXQoKBmSJqmq7ylthE3o4O46IZ/Zuir8
	KeJsqQSf+IO9r5Lr+JnZi0Vuida49Vq8SDKTBRrel4uhrmzyxEV8kcwCk/KKU+6viYTc/Jf9FAn
	rUxDmTYtIIpaJK3KfSblACSa2feM62XOTtt5kD40EoBfIAgw42xv1hRiwasYomxrHHbjYYYdazn
	JnbfKkXhPkkcsetPTUinnhkSjynnELeWnrvjNp5PemNT47oqIpCinFCrwmxW7I44lI/LEi5stTY
	tA8qp89FsA2DrYSac+6m7Lubylepxriy8TuRXSV8G7v+RhJzgB5dNoKgUcCE13Jn+BQMERYBt2Z
	hAIoTC1DH9/bVT7rmApqiMAaw1D/KkSRjdUhcH/BQs2x5vS0p9RIRz0viJJHGwjwibpkCvgUlgv
	qYeWaLPOnlSbdMucuEn3Wb0wxyqDKgqqr1IRwUP9VCjT4PLaKWkQ==
X-Received: by 2002:a17:90b:380a:b0:3b9:c457:2c98 with SMTP id
 98e67ed59e1d1-3b9c4573abdmr2717474a91.5.1797787405555; Sun, 20 Dec 2026
 09:23:25 -0800 (PST)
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
 <20261219.phepheiYa2ih@digikod.net>
In-Reply-To: <20261219.phepheiYa2ih@digikod.net>
From: Paul Moore <paul@paul-moore.com>
Date: Sun, 20 Dec 2026 12:23:14 -0500
X-Gm-Features: Aa3M54oiGFpFoHe1KWt_G32H6_F-mYls4dAzIn7SPa5COJHcZnAL7wtxKgeADF8
Message-ID: <CAHC9VhQz0q5i_hBAmsc7V4Pn92wnsaR7LBZfCgVAaUHyWad57A@mail.gmail.com>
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

On Sat, Dec 19, 2026 at 5:34=E2=80=AFPM Micka=C3=ABl Sala=C3=BCn <mic@digik=
od.net> wrote:
> On Sun, Dec 13, 2026 at 10:14:05PM -0500, Paul Moore wrote:
> > On Fri, Dec 11, 2026 at 11:43=E2=80=AFAM Serge E. Hallyn <serge@hallyn.=
com> wrote:
> > > On Fri, Dec 11, 2026 at 10:54:39AM -0500, Paul Moore wrote:
> > > > On Fri, Dec 11, 2026 at 10:47=E2=80=AFAM Paul Moore <paul@paul-moor=
e.com> wrote:
> > > > > On Tue, Nov 17, 2026 at 5:18=E2=80=AFAM Micka=C3=ABl Sala=C3=BCn =
<mic@digikod.net> wrote:
> > > > > >
> > > > > > AppArmor, Smack and SELinux check the capabilities that guard t=
heir own
> > > > > > policy (e.g. CAP_MAC_ADMIN, CAP_MAC_OVERRIDE, or CAP_SYS_PTRACE=
 for
> > > > > > Smack's ptrace rule) with cap_capable(), usually followed by th=
eir own
> > > > > > internal check.  They use cap_capable() instead of capable() on=
 purpose:
> > > > > > other stacked LSMs should not have to authorize these capabilit=
ies,
> > > > > > which may mean something else for their security model.  This a=
lso hides
> > > > > > these capability uses from LSMs that restrict capability use in=
 general:
> > > > > > a Landlock domain that denies CAP_MAC_ADMIN does not prevent a =
process
> > > > > > from managing AppArmor policy.
> > > > > >
> > > > > > Add security_capable_lsm() for these checks, and a capable_lsm =
hook that
> > > > > > it calls after cap_capable().  Only LSMs that implement this ne=
w hook
> > > > > > see these checks, so LSMs that only implement the capable hook =
are still
> > > > > > not asked about another LSM's policy, and the calling LSM's own=
 capable
> > > > > > hook is not called.  The hook gets the LSM_ID_* of the LSM whos=
e policy
> > > > > > the capability guards, so that BPF LSM programs can tell these =
checks
> > > > > > apart, and so that an LSM calling the helper can recognize its =
own
> > > > > > checks.  Landlock implements this hook in the next commit.
> > > > > >
> > > > > > The new hook changes nothing for current users of the capable h=
ook, and
> > > > > > only adds a new BPF LSM attach point.  Calling every capable ho=
ok except
> > > > > > the caller's would not keep this property: BPF LSM programs att=
ached to
> > > > > > the capable hook would start seeing, and could deny, these chec=
ks after
> > > > > > a kernel update, and the other MAC LSMs would be asked about an=
other
> > > > > > LSM's policy again.  A new CAP_OPT_* flag for these checks woul=
d have
> > > > > > the same effect on BPF LSM programs, and would require every MA=
C LSM to
> > > > > > explicitly ignore the flagged checks.
> > > > > >
> > > > > > Cc: Casey Schaufler <casey@schaufler-ca.com>
> > > > > > Cc: G=C3=BCnther Noack <gnoack@google.com>
> > > > > > Cc: John Johansen <john.johansen@canonical.com>
> > > > > > Cc: KP Singh <kpsingh@kernel.org>
> > > > > > Cc: Matt Bobrowski <matt@bobrowski.net>
> > > > > > Cc: Paul Moore <paul@paul-moore.com>
> > > > > > Cc: Serge Hallyn <serge@hallyn.com>
> > > > > > Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> > > > > > Signed-off-by: Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>
> > > > > > ---
> > > > > >  include/linux/lsm_hook_defs.h |  2 ++
> > > > > >  include/linux/security.h      |  9 +++++++
> > > > > >  security/security.c           | 47 +++++++++++++++++++++++++++=
++++++++
> > > > > >  3 files changed, 58 insertions(+)
> > > > >
> > > > > My apologies, you had a couple of patchsets in flight with simila=
r
> > > > > names and when I was clearing out my review queue I mistakenly th=
ought
> > > > > this was superseeded by the patchset below (based solely on the n=
ame).
> > > > > I'll try to get to this today, this weekend, or early next week.
> > > > >
> > > > > https://lore.kernel.org/linux-security-module/20261118145217.2551=
053-1-mic@digikod.net
> > > >
> > > > I'm quickly skimming the code and descriptions and I thought I woul=
d
> > > > put this out for a quick sanity check: this patchset allows any LSM
> > > > that registers a security_capable_lsm() to enforce policy on other
> > > > LSMs when those LSMs call security_capable_lsm()?  Is that correct?
> > >
> > > Yes.
> > >
> > > I was wondering whether there would be objections on those grounds.  =
But
> > > it's what landmark needs (well, wants).
> >
> > Yeah, to be honest I'm kinda surprised this was even proposed, but I
> > guess it doesn't hurt to toss an idea out to see if there is any
> > interest.  However, in this particular case I'm not convinced the new
> > security_capable_lsm() hook has much value as it is currently
> > implemented (patch 1/6), and I don't want to change the CAP_MAC_ADMIN
> > behavior in SELinux at this moment (patch 5/6).
> >
> > Looking at patch 1/6 and patch 2/6, we see that security_capable_lsm()
> > is being introduced as a way of enforcing a capability check on a
> > specific LSM.  Unfortunately, the only LSM to register a callback in
> > this patchset is Landlock, and it ignores the LSM parameter, removing
> > the only thing that makes this hook unique, effectively turning this
> > into another security_capable() hook.  This is not a very convincing
> > argument for the new hook.
>
> The reason for the separate hook is to preserve what the existing
> capable hook sees. These call sites deliberately use cap_capable() so
> that existing capable consumers aren't asked to authorize capability
> checks that guard another LSM's policy. Changing the call sites to
> security_capable() would expose these checks to those consumers,
> including existing BPF LSM programs. The separate hook keeps the
> commoncap check and lets interested consumers opt in.
>
> Landlock applies the same restriction in both hooks, but the distinction
> is which consumers are called, not how Landlock decides. Landlock
> doesn't need the LSM ID, and I'd leave it out unless there's a concrete
> use for it.

There is no practical distinction in this patchset, and the argument
that this new hook is different from the existing security_capable()
hook simply because no other LSMs (currently) provide a callback
implementation is tenuous at best.

> > Even if Landlock incorporated the specified LSM into the capability
> > check, I'm not convinced this is a good idea, or even in keeping with
> > the basic concept of capabilities.  If Landlock wants to enfoce
> > capability restrictions on other LSMs, LSMs that have explicitly
> > avoided this in the past, I think Landlock first needs to convince
> > those other LSMs to use security_capable().
>
> Wherever the kernel checks a task's capability to authorize an
> operation, that check should be subject to LSM mediation. That includes
> checks made by SELinux. A direct call to cap_capable() checks the
> capability without invoking the LSM capability hooks, so other stacked
> LSMs cannot deny that capability use at this call site.
>
> In the SELinux case, Landlock would enforce the task's restriction on
> using CAP_MAC_ADMIN, not decide what a security context means or
> whether SELinux policy allows the operation. SELinux would still make
> its own policy decision. I'd keep SELinux in scope for the design
> discussion: the goal is to mediate the task's use of the capability
> without changing what existing capable consumers see or how SELinux
> makes its own policy decision.

As I mentioned in my last response, I see no reason to change the
existing SELinux behavior.

--=20
paul-moore.com
