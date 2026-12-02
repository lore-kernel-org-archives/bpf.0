Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796170158;
	b=XGDX5CDs83xrbmngkqdQ6uaFhWHi1dmF7KelaxXA9XK0Bgg8IRK+ss9nPLipSGAaZSku
	 jJBE23CvuQQx/yzgvwWOonNufZAuuVcaU/J3t5qcHko0WrA9R4+eqGFbq6cDaKzD1vckF
	 AcHU2dYmurjTlMFS/Y7prr04qiVYE6L6m0Oz4WictK8Lq563JZJImWXlEvS6pjpeD4F4A
	 BqlwVSN15m8TRAiJCg2GrC4ZSoNNw27l7R/9vzqMTPcGAXKh41bSn5ygeyxDoNPg+OMgu
	 ufUZHnrYiAe1PNPELQbBhXidruWbkQjXltbUx37jhcJSKPQFqiDBbwPimDpMMMJj1rQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
	b=A4SqqeyB7cKrvf8hRe8ivL+xDjRUb9RGSa69V4fLGmbPBn6JPzV90A22W7NjkxGJ7VKl
	 yjXCJmozolyIeRigOBVWy07acTjdAfzgTfVJsAVabNhrBBj1cQzkeqtXoav+3lJxDJp2M
	 SFMEX/haYz5ztGpFfrXm2M1Iwef3d3yCj9m7Ee/mOR+a++Xw10S6zPlpo9ioMIFIVIEVJ
	 4K7nz/lEJ0nZrlCBDllSyhXa9KG4fJyqZiWa8yKeKBr6MK/V1JVJQ1av+9FagFfgwWrmv
	 pTI4JdyGH//TLraeI0ptjH2/d2F8vU8mcjoCvbQTbD8gCFLOjo3KTYv6Q6kXJfeqCqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=APMG7U5t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FAF606A327
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 00:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85FAF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=APMG7U5t
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1788758a91.0
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 16:09:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796170157; cv=none;
        d=google.com; s=arc-20260327;
        b=Q70BozQ9cpy7xwNyZs5V4395My7rq1L8HHIPevWWuebl/NH+SpKqsbeemQPFyxtbUV
         8Vu4+cnhuQ9XWWmt/UdHkQqcxOgcGj6p3FtX415ceVKDJ5h3fkMbbhGiKTgB9rkVHUcY
         PsvZL/PvQVb55aL/ycAt6H9HzYEYHAM9jdIXgDwiOdNoznKaMd6TlLxZGZHQ1u0d8i2U
         ytCgQM2RD1N9rjlCfMc0ICMZ2Co9hH2ciKr5VkTIio4ldxtEclYr2TSbMHWOiDyxbfAl
         YuIAO2opeWTWpl2XCYtrobM7NDS3T+xMItJki0W6UeDN9RlupVZVO2AcaFaVPwZogLt2
         zEVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
        fh=L87ksoGSDlQi0EEwLincdDB8JSX/jWgoG09MCV67wqI=;
        b=hhYGxoGrdj/++R2hE+58Vrb4z1vUW82iFVpOiJKgaJHnM+MPronjimElniwOhCPQMw
         NobsyyTv0ru08U+RsX2+h3iu2ETUdHVy3Og39Wpg+NK8DePKlgRD3tN0Dbb2Pa/rywFx
         EQopmzTm/TPoAH0qiiTvoJaU80kfBGFHOseSYUZjqwNBtdeRjIqnMXwKaSl84rsNLjef
         oFpt3UCUalosWTmLSmNC1ZWJolNhpHuMhmZ91yzBkHyoizqxQesvS2iwMF4pKPMR+EuW
         oCm2iJXsPCT/5gQlzjYzJYl18dHZO2V1Sh2UxHUzSdjq5L9W/+F25pIDmV/0b9AQMB4l
         2lEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796170157; x=1796774957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
        b=APMG7U5ttnU1ETjmeXf5nQpYW4dhpbwXi1hqYuiR/Su1c7RqVr4cjxGUiTjvJJWSQ8
         UxlsDuHB3CwwWf0clAgHqnyx1gFgEfwCEFdbXxaieehuU9kRva+mWg9baVMLyvnr4x4q
         rCul4Z35jc9SScWtVHdAzRUjpqe4AoJDFhLet/4hNrWqYQqNQKGLXjd/gmhEpbEzJgyP
         mzCV+tofcgrlqnqIxXdTFmMVPec3mhlyqhvWBKH357CGDCp4jI0qOD90yokLVScD32Km
         WZLgOJRnP6KjBoFeVptZRm6PidfJoi8AKZFMBRKwXnpyN4MMFkurkoewYZcgZX66dEcU
         WEUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170157; x=1796774957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
        b=0Zsh61IGI6tjCRzs/rX46IanNIthOS+srzAVY7Ds+/fy11cKsPG/vFxbr7ZMt1NFMa
         7k8lZzExQ2TZXvnPpSaoxrukLuT+41sdK7URgDmZsczFUI0H5z8V0N2VCGqCOVEC/YJQ
         uBuEj0d8LcS+kaRWgr0uV45dHgvLU7DazKRrhrEKScVNTmASpoh7NCOdRT1aOZKpEyHG
         pJoGiZKrCnK1spj6CDHBJQLQ5eF+oqSePdRo7Zt+AyKpZegfFo1n6tSt5tL5CusFpmw+
         ZkYiIzVz+GSExvWgKDhfvJDfdApgkI/wbsCTkiny6t0HRlcCWLFDrx6m+AphmaEg7/6h
         6OSQ==
X-Forwarded-Encrypted: i=1; AL+hErHnrHkusMYC82d95dYM+nUNKjoI1N8QegTkHHVee//gVOlabIfp8zfJOCXCjffM/ocWryk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jGBFDeDrX50BJnIKMeK2JCKWCx/TZGKCxYLH7RncAtDUcn1uB
	2mUX2btAAjrhTYn3eCWpzkoO+EMuyGE8OLzQxcqkcethPd2dvYFgH9oT4Fh6+DT6Ln/63j/A26N
	mVmrURWoTBjytX/yPIUMJtGzndWJPshPs6SMOT8qV
X-Gm-Gg: AZFdTZfjeKsyRwSM61//1R8f2Ml1cJxST9iHjYJ49s8EH50AP714X7vwjsjH7JK+cHh
	9ErHUGPy66/64h5lAGym2Y0h/xwDvtJqzOTQODqlGwX1sbO7ZQ+Me2JqTLJAy5kYZ5I5Zgdbp54
	SusV4huCps3uKcq7HLRgOyJvVfLm9aJ6LVaITzqk3zEo3Alx3oifKEWkhiduCXqHMSPxApUxb0p
	dftlaBLeJ3e1UPOzMu7psLnmllcl3dcMIoGT29j3VruMROg0LOVKkzap7avZA+tbVHEkLvttwES
	39KzvGWCJv2uSEyb+kBkDY1bDcJXxE7odepel4ntpVFlv/bF2eFwzzo1leDUkUsKjuR/DlfBQh8
	Sxi6VfiSQeGmk3IZhV103hZd7mVLUC6X9XJnSHleYGLCueoto1hNEN/l2YBPLx6g1v1moo1CXa/
	e+l0oBWGSLj3oNVg==
X-Received: by 2002:a17:90b:4b85:b0:3b0:96b4:ceb7 with SMTP id
 98e67ed59e1d1-3b41c7c2384mr39523306a91.8.1796170156684; Tue, 01 Dec 2026
 16:09:16 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-work-exec-update_lock-v1-11-e489035395b8@kernel.org> <cd715ed46deb14d0a7becc6defb029b6862024758c2392d1cd203e806446fdca@mail.kernel.org>
In-Reply-To: <cd715ed46deb14d0a7becc6defb029b6862024758c2392d1cd203e806446fdca@mail.kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 19:09:05 -0500
X-Gm-Features: Aa3M54qyPay8QCCB4uzKqa9VeProNDBx1Y_Jb57-rotGOC3Czujre5K1kYLbi_A
Message-ID: <CAHC9VhRzqXoZfVV63Feag1h6qG+m69+HHXV_8DKbXP29OP+mkw@mail.gmail.com>
Subject: Re: [PATCH RFC 11/19] selinux: revalidate inherited files before
 taking exec_update_lock
To: brauner@kernel.org
Cc: bot+bpf-ci@kernel.org, jannh@google.com, torvalds@linux-foundation.org, 
	linux-fsdevel@vger.kernel.org, acme@kernel.org, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
	selinux@vger.kernel.org, kees@kernel.org, linux-mm@kvack.org, 
	linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
	david@kernel.org, stable@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
	daniel@iogearbox.net, martin.lau@kernel.org, eddyz87@gmail.com, 
	yonghong.song@linux.dev, mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 6:49=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
>
> > selinux: revalidate inherited files before taking exec_update_lock
>
> TL;DR: Moving flush_unauthorized_files() earlier changes the comm logged =
in
> SELinux AVC denials to the pre-exec name instead of the new program's; as=
ks
> whether that is intended and, if so, to note it in the commit message.
>
> > diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> > --- a/security/selinux/hooks.c
> > +++ b/security/selinux/hooks.c
>
> [ ... ]
>
> > +/*
> > + * Close files for which the new task SID is not authorized. Called be=
fore
> > + * exec_update_lock is taken as closing files may block in the filesys=
tem.
> > + */
> > +static void selinux_bprm_revalidate_files(const struct linux_binprm *b=
prm)
> > +{
> > +     const struct cred_security_struct *new_crsec =3D selinux_cred(bpr=
m->cred);
> > +
> > +     if (new_crsec->sid =3D=3D new_crsec->osid)
> > +             return;
> > +
> > +     flush_unauthorized_files(bprm->cred, current->files);
> > +}
>
> Moving this call changes what the resulting AVC denial records contain.
> Denials from flush_unauthorized_files() go through match_file() ->
> file_has_perm() -> avc_has_perm() and are formatted by
> dump_common_audit_data(), which logs the program name from current->comm:
>
>     audit_log_format(ab, " pid=3D%d comm=3D", task_tgid_nr(current));
>     audit_log_untrustedstring(ab, get_task_comm(comm, current));
>
> Previously this ran from selinux_bprm_committing_creds() in
> begin_new_exec(), after __set_task_comm(me, kbasename(bprm->filename), tr=
ue),
> so the record carried the new program's comm together with the new
> scontext.
>
> The new hook is called right after close_cloexec_files(), well before
> __set_task_comm(), so a denial for a revoked fd or controlling tty now
> reports the pre-exec comm (for a fork+exec, the parent's name such as "sh=
")
> while scontext is already the new domain.

While the "comm=3D" field in the audit record isn't a perfect tool, in
practice it proves to be rather useful and changing this behavior will
likely confuse users and admins.  We really need to make sure that
current->comm is set to the new value prior to calling into the new
LSM hook.

--=20
paul-moore.com
