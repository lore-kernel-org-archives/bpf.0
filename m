Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797004493;
	b=bnlJAfLgGqp7FtcZBpLVsPlDDNJNShowvyk7mXBZMMiQcxAOJbnVlTvwWKiq/BAiOxfD
	 Xl8OOcDZfht2VY974yEloWUDRpLaG1YlTlU7pUAEQE6Dey5Yo2Lgjv/dS05UwVtdZu7gI
	 5fb34EqY3AJInff4KH+BE4N0vyAzKIwt8LknRRB+UxClsZVqo8+AfqxUJ2/Ejph6igFmS
	 1h1KbgIpSuop3ZFIx8C6OdJustbo4RVtAzwoUblbKtrCBsB50tcwURJK9gJjvkS7Slev6
	 ifFIip0EV6DzeQjMv0sPbdG5DIqpXuguSNppMmkR7AD5rjMoSA6hQxTTaQ82f3wS1vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vBXcswd8ncAEPHQWMKOBkFvgNFbbSO3M6nVm6JOumsk=;
	b=qzTby2FpzFw4Q9DOkN4VJCscIaJ2PNNhNIJ5B9iehaOlYOciPJiY6Qd67/QV+7CvBqMa
	 tnSr0n4xmir+LpSoRZBoMYBQ9QbgPp665EM150fPPdtfPTUOtZfw9MZCt/IvmRmZUnXU5
	 o/DkW7gzy66uFvvCwL5+u9euUIo+5Kmu67vsHaU2bUwL1PkYRCRo+HvEEGqMoAqo6uo7B
	 TC0peXhidrz+2saqWw3SKy+krftzQaMbjlyy7mjsiO68D6qNTNlFdhmksjl5R9kmEQfoo
	 Mo16YKOVKRn/46O4oZXPCuB4XWGG07LCNCI0Mj2XN6aC/mi6FEGyh95QizG/v2orPug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=H5XszBH1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB3E5606A325
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 15:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB3E5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=H5XszBH1
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f03920c477so9811685ad.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 07:54:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797004492; cv=none;
        d=google.com; s=arc-20260327;
        b=rbND2wxsrSuT3frELxg1pCNCntxV3BfuHLin+FefqO3gTPMB/jydkv8KIkc3+wyxd0
         I6QNKFiYA7Te0WhNDt7j/8DWhD6galwZiJ3TMTh+UiHb9GMw13vHNr3usC0LyGTiBOXN
         /obJXtk+gaUAnAjj3jMN99GNmpREWqU7IAaQvq91lK8eetURl45YFY90gYVUDv9I3Mxd
         upeBhcLozwP+59HRKKKfSu8ILgajMRAGaxRWv1sadJvp2//janiTp47QjdO0+MPSfJVQ
         8pho7/x8ymEd4J5WOM0QPacvaHHuw4m69r1V1myGIqgsBME/AeMQD4ncp0ak7T9DlvBL
         7q1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vBXcswd8ncAEPHQWMKOBkFvgNFbbSO3M6nVm6JOumsk=;
        fh=ErSc1CEHQHyoScIrXagpi4X3kMQ4CDx+ovScLGhm2NE=;
        b=m3DfTZF3j/A5UUwxBt/GPjg3j9QDVc3wlhlZ9u5ymNxC0M6cLHOXv9kxnm9Xm35HOE
         PyoYiqg/0+EG1gFaUmxTYfISgUpaEuHkLzZhsSYCAIZ54ocRP6WU2JX27XphuIw+PWMR
         IyzpY5igY2kv447rA63xQ62Qwcqu0hKHz3YUf0yUTko2GM3DghZyCQVLY2LhW2PYBYG5
         VoNvXP1D3Crb5zr7nyKXRGp1b5wkxJKKfNBXiCNcrL6Si7EUIdY5OQ9u8CVNWwihtWxE
         /QbzGzx2e9LacMBbbpwxOGMaQDIS5HhEHZY2VrK+dz7XhCDN0F03MafZ3cH8s/wovSlV
         2dKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797004492; x=1797609292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vBXcswd8ncAEPHQWMKOBkFvgNFbbSO3M6nVm6JOumsk=;
        b=H5XszBH1pIaE6Xl56U4HUIcoGNvtPrb8nVQckIkKqkCXL2JSc7nX1maLgZI6MCAJ2k
         dhBnjNkCaolw72wn/O9tCfVFwPDFOD6VLaG1qeQUFFBXWxENsDjVpLsJCRRRr+Ulg7DY
         mbkZjvc2e2UR+UGxyfiADkfn+dJHfAsRvk0GaCI5b4xQRK7LTRJwNB4Lz8zh6UXAE1il
         h3tTveFrGSHET5dDLq53X4sKaJtxl9hoJ2kUc66R9xU0mWA0NQypw3hP07Z1ovB+evor
         UkLjQ9HU1KC0+FKzW6jswElQbiOhPHK4jyjB82ScVA5Drh/5vCmwHHKTGrTRSwX24pxh
         aU1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004492; x=1797609292;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vBXcswd8ncAEPHQWMKOBkFvgNFbbSO3M6nVm6JOumsk=;
        b=0Ccnny90n40syoHpknDm2X+IrP3f+ISWPwZ+LaoKQ8xdv5daumNrkkSIw+Dnbem6T6
         6iH/lg2DGBXu2BsHO/eHwVGweS5dZSR4RAJGq1mlv58dOZsKHO0EcEwsJrluAOAd1vMZ
         +pLQWpaNL4gMehjqBX+KNJOzjkFcLfbv9WtloVBZJ2A/Pef/uGAUsaYj9sF70vEZtII7
         dkXsQj4KvOT5KYSDOVm8n6qg3BHzhNJe3Uopveptpqz+5JZlLgEwPyXTzGkUn4z91XiR
         yRHnap/YOITnKZH7JedPGlCvdaWF7fsjiFKUdCnUESaIUe4PAbgaxhFgaf8NW3p6EyO/
         WmIg==
X-Forwarded-Encrypted: i=1; AL+hErEmZ/qgOhxNwzuaOGyNvQGUgXBXL/NOEZtX5hFFGzts3Hz6+yubVyy2LJGzk9FcUeEilLA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAKfvMKUw4va1YoO3jRVEitzWGdp/w3BQSnAshySV6Hrn8FA3Q
	259cbacQUdBxAwJ2MtOlzSFB48Kxn+QfuHOf2kU1PkQssfVqY2UmsblG6i8Ve+H72Ip1YuThJT1
	t+aC5bVBVj3rxJP249ps8XSZJKOijYoWD6zELWpd6
X-Gm-Gg: AZFdTZeZSafTZc6TFiVvAXv/uxGNkRLQVSGGNoeIMS4XVJEOkNYdvhwomQho3R4IHaI
	FbPWRmro/jYTHL9rQTDgzGtmaOMqSI/CFEpdCu7/Zma7kSbqk5nIktuGnlQh3mnFK2VreCpAka/
	/J8eT8UGvI2U3waHlCQUygbf5dpDQMs2a2zarKjOX2H/AGh6npg+eulRg9u+3WvuTdIJFiNGLEd
	hmro1nX+0myh5iLtHwWtrUBXlhqWp09kB6jJFmbDdp7AhGvqMPyYnXGUJDB7oXhB8Md0thWzarL
	i7gKOoBSV5JEuwa1K4P8mHU+LqOqzgYzN/ewkGCrjLClIqDSiuDMSoVO4csxqDWatM9sJ0AYLWE
	sGyQYy4TQ5FNIoVc91cghJX/7OyvznMPpgjy7P4aDMW1d6rN40NRRWg==
X-Received: by 2002:a17:903:b50:b0:2cc:6018:f030 with SMTP id
 d9443c01a7336-2f47b7e70fdmr32007015ad.14.1797004492208; Fri, 11 Dec 2026
 07:54:52 -0800 (PST)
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
In-Reply-To: <CAHC9VhR=nDNKhGs8zJb1aR+7WUXKb+vdcwKAkUxJhRFuiUkCNA@mail.gmail.com>
From: Paul Moore <paul@paul-moore.com>
Date: Fri, 11 Dec 2026 10:54:39 -0500
X-Gm-Features: Aa3M54rB_kE_K3_y6EvehvWy0w_IstiAc4Myjs2YnGeI-XM7763lmFwU6JNddMA
Message-ID: <CAHC9VhSAZakZQjppT9ki75fgzMn5RfE+WFh+jREJU28kNa+g_g@mail.gmail.com>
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

On Fri, Dec 11, 2026 at 10:47=E2=80=AFAM Paul Moore <paul@paul-moore.com> w=
rote:
> On Tue, Nov 17, 2026 at 5:18=E2=80=AFAM Micka=C3=ABl Sala=C3=BCn <mic@dig=
ikod.net> wrote:
> >
> > AppArmor, Smack and SELinux check the capabilities that guard their own
> > policy (e.g. CAP_MAC_ADMIN, CAP_MAC_OVERRIDE, or CAP_SYS_PTRACE for
> > Smack's ptrace rule) with cap_capable(), usually followed by their own
> > internal check.  They use cap_capable() instead of capable() on purpose=
:
> > other stacked LSMs should not have to authorize these capabilities,
> > which may mean something else for their security model.  This also hide=
s
> > these capability uses from LSMs that restrict capability use in general=
:
> > a Landlock domain that denies CAP_MAC_ADMIN does not prevent a process
> > from managing AppArmor policy.
> >
> > Add security_capable_lsm() for these checks, and a capable_lsm hook tha=
t
> > it calls after cap_capable().  Only LSMs that implement this new hook
> > see these checks, so LSMs that only implement the capable hook are stil=
l
> > not asked about another LSM's policy, and the calling LSM's own capable
> > hook is not called.  The hook gets the LSM_ID_* of the LSM whose policy
> > the capability guards, so that BPF LSM programs can tell these checks
> > apart, and so that an LSM calling the helper can recognize its own
> > checks.  Landlock implements this hook in the next commit.
> >
> > The new hook changes nothing for current users of the capable hook, and
> > only adds a new BPF LSM attach point.  Calling every capable hook excep=
t
> > the caller's would not keep this property: BPF LSM programs attached to
> > the capable hook would start seeing, and could deny, these checks after
> > a kernel update, and the other MAC LSMs would be asked about another
> > LSM's policy again.  A new CAP_OPT_* flag for these checks would have
> > the same effect on BPF LSM programs, and would require every MAC LSM to
> > explicitly ignore the flagged checks.
> >
> > Cc: Casey Schaufler <casey@schaufler-ca.com>
> > Cc: G=C3=BCnther Noack <gnoack@google.com>
> > Cc: John Johansen <john.johansen@canonical.com>
> > Cc: KP Singh <kpsingh@kernel.org>
> > Cc: Matt Bobrowski <matt@bobrowski.net>
> > Cc: Paul Moore <paul@paul-moore.com>
> > Cc: Serge Hallyn <serge@hallyn.com>
> > Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> > Signed-off-by: Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>
> > ---
> >  include/linux/lsm_hook_defs.h |  2 ++
> >  include/linux/security.h      |  9 +++++++
> >  security/security.c           | 47 +++++++++++++++++++++++++++++++++++
> >  3 files changed, 58 insertions(+)
>
> My apologies, you had a couple of patchsets in flight with similar
> names and when I was clearing out my review queue I mistakenly thought
> this was superseeded by the patchset below (based solely on the name).
> I'll try to get to this today, this weekend, or early next week.
>
> https://lore.kernel.org/linux-security-module/20261118145217.2551053-1-mi=
c@digikod.net

I'm quickly skimming the code and descriptions and I thought I would
put this out for a quick sanity check: this patchset allows any LSM
that registers a security_capable_lsm() to enforce policy on other
LSMs when those LSMs call security_capable_lsm()?  Is that correct?

--=20
paul-moore.com
