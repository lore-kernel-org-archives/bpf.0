Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797218060;
	b=m/fvEt7XXsIYMD0DsCDM1WN1DtCiySsWwVO09FwzqX/I8/31BV1PfPejNwh9ezN7J0yL
	 y/op+K68tdf/H9n6HLOSJYA4qea+9v5AVN4xGstH1g+I3VFBczXrUzfpYxm1dwlngIsbP
	 RjAF/m10/YdS03PBsR36fZD9wzjJ47mvfsdVZ+LiN1MdBO/cqxIPneILCotAX0r4idy8Z
	 kO5eA1eq2Fo6HgH6E323EcsWE3eoRUPmRL+4WL9GgvhFz9u8sri3TYvaxLCS6Ve/CsohW
	 DCAT5hZ5LZIc+NjrV3EH6JEtSPz+qAKEdfZtceMD/snQTVbFsoAexKoJi30pnA836xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yib3tt+vmk7F4hKyj6N+rYu4QqxUUsWlip2cbtBTVLI=;
	b=apbikVUNs/h7SgK7dLMga3vGN0XKrMvvNad674OdrB85bu6a/A/rRnhxGZd4E/Umk6DB
	 tKINJLste/cTpeT6UVSAPy6crWVLgWUuNmgIX6DM8J87zfqLKXmOsyf3sdz1Rj/2T31uQ
	 T3sktwLdVNXIs+NndJcx5rP+9HveXB4GvqKJJWh6nIObgvCH7hweB9mn44oNJXiRKOgit
	 PGN/XNJEp3IDzn+8FmQntxInB4RHVjWq3aOSk3Z5BX/li3u+6pCAnCYlw33z7LiagWIo/
	 15hq7lilP3LDTEkA05qj0UJ/L7v5MS0TWyAwADoYsahS2Sn9FP82waHoq7N8qOQZvHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=S9PNhCok;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB91606A336
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 03:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB91606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=S9PNhCok
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1babf0ab1so371677a12.1
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 19:14:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797218059; cv=none;
        d=google.com; s=arc-20260327;
        b=UJPkWoI1EvY0yQdZQFZKsRJ4L4jDjrvqi1ONq/egI+tU6ATTLYMLHiL97x1xfRD1AY
         d1wd+NQzM+NxJAm3iaQFC++VeZaK+/N6FJmPag9pMYVDjf/UI3bm/aDWE18CzcUDr18K
         iuijNBmfuWzrppMLjD5aeGT/1zBnMj49xN8/+aRyD9UgREvJ1Mc4l7styI7ZkF1TlVES
         um9tInz8wkVuOGy3rFqm9W86FUjJy5UUTtH72S7ZirPukxq4RrERDsCtjrKRdOnWM5IX
         SqV0DY84sc20o5FmCX0F1gnDET3wDXDdWB7OuVw92J6+bSjMM0hnQK2ogZwJpvarsrXe
         71kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yib3tt+vmk7F4hKyj6N+rYu4QqxUUsWlip2cbtBTVLI=;
        fh=QWyDRHwmEIhBy6eeMysT6OFiG8s1L5hf7iU/Nlrq8Xo=;
        b=L0BskJ70lMuWRMt0UbBavwvH7UkdKXVQ7UOjvPIq8IrYGLfK1DChdr84sXN/Ot/OgY
         ltX4VQwdd3YYvIFym7JXuhhNBxyKhpv114nITOQh6P5kb7BqsnceJ/otpLwkhtatpFfp
         Asl8rVNGsSieeQGiVZxzZAm3mkxK3Gpgh9lDFys9VTv19l5j6l3k+y7wzS74veWLzKlf
         VexwFV33AB3kpOyyPkn3IoL23K+R4i30XCEdWH9dL/CU83gYYl80n6aNl7X23SReyXEY
         udFWyrkQL6z8420toTQ7ZHO0srhNL2R2aCWPl1MQ7mFu9lJcZ7v6Yp+8OH5rzUKGmEy4
         xZ4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797218059; x=1797822859; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yib3tt+vmk7F4hKyj6N+rYu4QqxUUsWlip2cbtBTVLI=;
        b=S9PNhCokfnhj6vXk6VYFOQ66uE5Z3lLkI4QhZ+tXdn/fYsCpTIMe37Z384f9b47iJr
         ieyL6MxBSW7hgowuYmqS4CuEY1heBZzMRw5oIFenkZCI/jmuHXp6pZHUR+RMt9n7+3Dr
         rtlz4hRtcJronSyYG/meJKaWYavwv2aI4mXr2NhWl8vAUICehkKXRGXixInGrin9c/nG
         zX41/cM1CQ3hWZh4r4DgmqvJ9QJw1N/y3Rg7WJhrTlltbb2uHpa1H6QAWcKekHNS4Pee
         JTkd3TMMiuLZ/1bnVwm+k54UoZp4q3+hAjCx9J8bdXwir1WhbCGafmJ4fXTqnulLg2ji
         8jMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797218059; x=1797822859;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yib3tt+vmk7F4hKyj6N+rYu4QqxUUsWlip2cbtBTVLI=;
        b=l1UPnXJ7RVmT7xrpmmTbCTGdeIBP/QW3yYCltkL6VSWUXDwXO5d6rYCX2pCLhF6M15
         gGWA3S3WvDiOw3q73ALS0Sa6hgOeqqidwamtFwJHyx4YBeHk2o0WoWWAFPjMbGmrdZh8
         FtRjad3Pc07Gu0r9xLcWkKnRNjERNYnY/i/nYz25XVOZcZvQN/CMx2o3aB5qzHNmXRed
         z6qhWG9jd8xDx56MN9a7RXH3YQx4yY+ewIRqjd6bp9QpmRUAprjIy6hrvZZxQ2ikiED1
         4WXVIMN39XqqiPRKVTTj49QIYLwBd2gG9OVQzpKgouBRDhGeOVLWhm7keowxUU0iCm55
         YTcQ==
X-Forwarded-Encrypted: i=1; AL+hErF0e35Wa/loXKc1CjTvLdDoGiBYicbb+1P67RXndGKVmmVV1wbg/ovj8Cx04nFMCB+7ia8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGpUPDxXxjIrEWK/dWurq8psCS/RFQyv+LvzCWn9PYUh3EwT+F
	gzIs/3SRaGbn96fv9nnB4F0//9d30/K4EZxXgPm0oIFP0+arYTwQdZJ8l29fEkmPD189A/DbfpJ
	gIYevmKVPtTVVTfOg+ji5Chr97g0tGKLYVIJPV8L7
X-Gm-Gg: AZFdTZfnzOZhuVuUOnaxn+aecZ9l2JjQSnyLK5wP2gTK5cUheQS05mQ9g6yWZLopyXU
	779XLodCGJUMQ0oOwhLD/fIu9S+Q9ip8n7sdb7y5stSQOHu8l+UO+8Cb4l2E+FKJH+m4VwZuUnz
	+tqBrBvjuEkEEf3/ivaJwo4Aj3+hshKO4bJNsqt2VRQxNihv46x5UdPyb3a2OZAD7vDkj+AmOqi
	S+EJ13jccMKEO9SscQVshgvv9KsteojNUKsVAPmb4aO0Cv+1l2czjNPOqB7UoH6RNTk0/Vy69bW
	XQATXW9LENgMhg5zUMqUq+/sBHKDpC6d/tm2GgBq7b3JmIybKYxNT1WqNLWjAb9jqbabWG6LDqE
	7bTDr03F5cU7RacTjn5tr5c6trSBGcpqCQllXDSQaY0x72b2BU+w/8Ry/PuzF67zVpO9uxsVI2I
	d23evBW4KblSh6Ui2sUmXgJcSUDMmg
X-Received: by 2002:a17:90b:3f4c:b0:3a7:b260:9ced with SMTP id
 98e67ed59e1d1-3b8ea012902mr3435601a91.58.1797218058683; Sun, 13 Dec 2026
 19:14:18 -0800 (PST)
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
 <CAHC9VhSAZakZQjppT9ki75fgzMn5RfE+WFh+jREJU28kNa+g_g@mail.gmail.com> <axwoL9x/q2WJSkvN@hallyn.com>
In-Reply-To: <axwoL9x/q2WJSkvN@hallyn.com>
From: Paul Moore <paul@paul-moore.com>
Date: Sun, 13 Dec 2026 22:14:05 -0500
X-Gm-Features: Aa3M54rUax5GgyRil617B-7fzA9zaNXjMBE4yAhFf7WnrkFumgowA9xi0hfX-4Q
Message-ID: <CAHC9VhTV=HD4sOb1YhAJ6Q196DLYLYRUW9mc_4uo+1OyTdPFng@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] lsm: Add a capable_lsm hook for capabilities
 guarding an LSM's policy
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Casey Schaufler <casey@schaufler-ca.com>, Georgia Garcia <georgia.garcia@canonical.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	James Morris <jmorris@namei.org>, John Johansen <john.johansen@canonical.com>, 
	=?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, Christian Brauner <brauner@kernel.org>, 
	KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, apparmor@lists.ubuntu.com, 
	bpf@vger.kernel.org, kernel-team@cloudflare.com, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:43=E2=80=AFAM Serge E. Hallyn <serge@hallyn.com>=
 wrote:
> On Fri, Dec 11, 2026 at 10:54:39AM -0500, Paul Moore wrote:
> > On Fri, Dec 11, 2026 at 10:47=E2=80=AFAM Paul Moore <paul@paul-moore.co=
m> wrote:
> > > On Tue, Nov 17, 2026 at 5:18=E2=80=AFAM Micka=C3=ABl Sala=C3=BCn <mic=
@digikod.net> wrote:
> > > >
> > > > AppArmor, Smack and SELinux check the capabilities that guard their=
 own
> > > > policy (e.g. CAP_MAC_ADMIN, CAP_MAC_OVERRIDE, or CAP_SYS_PTRACE for
> > > > Smack's ptrace rule) with cap_capable(), usually followed by their =
own
> > > > internal check.  They use cap_capable() instead of capable() on pur=
pose:
> > > > other stacked LSMs should not have to authorize these capabilities,
> > > > which may mean something else for their security model.  This also =
hides
> > > > these capability uses from LSMs that restrict capability use in gen=
eral:
> > > > a Landlock domain that denies CAP_MAC_ADMIN does not prevent a proc=
ess
> > > > from managing AppArmor policy.
> > > >
> > > > Add security_capable_lsm() for these checks, and a capable_lsm hook=
 that
> > > > it calls after cap_capable().  Only LSMs that implement this new ho=
ok
> > > > see these checks, so LSMs that only implement the capable hook are =
still
> > > > not asked about another LSM's policy, and the calling LSM's own cap=
able
> > > > hook is not called.  The hook gets the LSM_ID_* of the LSM whose po=
licy
> > > > the capability guards, so that BPF LSM programs can tell these chec=
ks
> > > > apart, and so that an LSM calling the helper can recognize its own
> > > > checks.  Landlock implements this hook in the next commit.
> > > >
> > > > The new hook changes nothing for current users of the capable hook,=
 and
> > > > only adds a new BPF LSM attach point.  Calling every capable hook e=
xcept
> > > > the caller's would not keep this property: BPF LSM programs attache=
d to
> > > > the capable hook would start seeing, and could deny, these checks a=
fter
> > > > a kernel update, and the other MAC LSMs would be asked about anothe=
r
> > > > LSM's policy again.  A new CAP_OPT_* flag for these checks would ha=
ve
> > > > the same effect on BPF LSM programs, and would require every MAC LS=
M to
> > > > explicitly ignore the flagged checks.
> > > >
> > > > Cc: Casey Schaufler <casey@schaufler-ca.com>
> > > > Cc: G=C3=BCnther Noack <gnoack@google.com>
> > > > Cc: John Johansen <john.johansen@canonical.com>
> > > > Cc: KP Singh <kpsingh@kernel.org>
> > > > Cc: Matt Bobrowski <matt@bobrowski.net>
> > > > Cc: Paul Moore <paul@paul-moore.com>
> > > > Cc: Serge Hallyn <serge@hallyn.com>
> > > > Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> > > > Signed-off-by: Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>
> > > > ---
> > > >  include/linux/lsm_hook_defs.h |  2 ++
> > > >  include/linux/security.h      |  9 +++++++
> > > >  security/security.c           | 47 +++++++++++++++++++++++++++++++=
++++
> > > >  3 files changed, 58 insertions(+)
> > >
> > > My apologies, you had a couple of patchsets in flight with similar
> > > names and when I was clearing out my review queue I mistakenly though=
t
> > > this was superseeded by the patchset below (based solely on the name)=
.
> > > I'll try to get to this today, this weekend, or early next week.
> > >
> > > https://lore.kernel.org/linux-security-module/20261118145217.2551053-=
1-mic@digikod.net
> >
> > I'm quickly skimming the code and descriptions and I thought I would
> > put this out for a quick sanity check: this patchset allows any LSM
> > that registers a security_capable_lsm() to enforce policy on other
> > LSMs when those LSMs call security_capable_lsm()?  Is that correct?
>
> Yes.
>
> I was wondering whether there would be objections on those grounds.  But
> it's what landmark needs (well, wants).

Yeah, to be honest I'm kinda surprised this was even proposed, but I
guess it doesn't hurt to toss an idea out to see if there is any
interest.  However, in this particular case I'm not convinced the new
security_capable_lsm() hook has much value as it is currently
implemented (patch 1/6), and I don't want to change the CAP_MAC_ADMIN
behavior in SELinux at this moment (patch 5/6).

Looking at patch 1/6 and patch 2/6, we see that security_capable_lsm()
is being introduced as a way of enforcing a capability check on a
specific LSM.  Unfortunately, the only LSM to register a callback in
this patchset is Landlock, and it ignores the LSM parameter, removing
the only thing that makes this hook unique, effectively turning this
into another security_capable() hook.  This is not a very convincing
argument for the new hook.

Even if Landlock incorporated the specified LSM into the capability
check, I'm not convinced this is a good idea, or even in keeping with
the basic concept of capabilities.  If Landlock wants to enfoce
capability restrictions on other LSMs, LSMs that have explicitly
avoided this in the past, I think Landlock first needs to convince
those other LSMs to use security_capable().

--=20
paul-moore.com
