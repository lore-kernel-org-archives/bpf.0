Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796069420;
	b=sJx+ioYBw3p0gc6XWUYxE2Pq41fHFK4OXCwBp/pncJDkciB9BUkvWaaoKfCsyVJCxurV
	 YXMqM16b1uVJ0D4g+GIpB5Yilu13aTohJ3DR37pFpsE/faIej0qoAtkznuAT8DBvNZohU
	 9CIL0CXQ3kvwyqUPkzTIQg82JFhlgcspTTrtWkSryMbhiLrLrfRhecS7CjOB8cayudOeM
	 zPvjjNgyX0gyto9eyhZrMXDCLGw+AFwvULM+vDvtJY8B8sFwDQslA9ir+KJawcAvbcyj+
	 DSjA6bVV5QyGewNFL06u6QANOzapa0TAYjmTFSylkdHvDfwykUv4ilJ6ktjX3qncnGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Hlj2bD1pu80CnPqVDf7YuxxFuayDdGju6L1NBypYbs8=;
	b=b2q02WtEMrRU2K/gaNzN18peosy5JH7VJ7/mEEjjCVB5Q7SNxbBl8DDgtKWZp4EfykwZ
	 SsjK+NxSYRx8HWwtfI40MDMsVmwxK6yCgzAmxwLRYCVoHwnQyChggNXLdi5L6B+cTZzgd
	 TlpSEvC3S4NRmi9pij+q+LUCMiDusOydBPrbECT58UyJpyaOEolP+D1TyHi3u3bmgaR2O
	 1raZZxue/NqJiJK2EUto1k1f2YyWzocBKqhV+rLqvTAKeeXHu0bZEFz7yPHnuOYBo31bF
	 WCJfaxBwuZ5z0xm3aW2HRAittc6BRPssAajaYsALjixeSZNi+Tl9BJFN0zq4YOLNSIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MUux6fgv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2254F606A31A
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2254F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MUux6fgv
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-679aeeddc6bso10778158d50.2
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 12:10:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796069419; cv=none;
        d=google.com; s=arc-20260327;
        b=ECKv29wFBytguz7Run6meW3pdgXe5wNAKdmYI2rbfoOVEVXp/IpGss2p30/C/KJLOY
         KmL5QI3SGJDigUfg8n5yH+Yi+bzn35WaoTKX7JLyORR1jU1SE8P/DLYGpyFnzV2TQKxA
         CTtALqDy7NXCQ52xWmH/dlHrBhbl04c4EngfsIeAyQ0qWCK69KeGH3VmzAabqhUlrOdp
         NFhA15Dm6+SUTL8QmWVGVEDaQvnLniC3Sv78JAyAYyddJTu4RP+PdwpXPhr2OGM1oun3
         Igf7M4zryjbWierwGwdQqw9ke8r9HHwFVBjeZo1SOQrtBazp+aeKg6L6KnjiH/jPfwD+
         wwMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Hlj2bD1pu80CnPqVDf7YuxxFuayDdGju6L1NBypYbs8=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=EANhvL0Pb4inbkFxLqeaxoZH8pwGgDiTPiDC99bH5CPcsHWEcf0i3gTW9r7rxGINHG
         dKe1sWTKoTtdtSNujjjbd0xDtzjoc00Z6s1lK4etKvZXFEsy7R0Ojj4P6oZgU4pcKDn8
         eIE3hO8HLR4nSmtwaFokHHFz73V8bipQyq2e4GXGF2/1w5cf5cBuOWzvwTpo4jDCq5LP
         tGQ4og7VsUbtd/Sro2+YdXwvsBRqzT0mcEk+1tVU6zGHos58V+77qRWaKYjQeIczGoUY
         b+4pH7wzajt8yc7nIuopYEex2JjgCGdPCrLJmR06gULyynfO+bShAn9UgHVcCyDWYhNI
         7pcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796069419; x=1796674219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hlj2bD1pu80CnPqVDf7YuxxFuayDdGju6L1NBypYbs8=;
        b=MUux6fgvVS9aEV/iBc4pMQ0szV6U3ZFAiZtiy/BLrBkgUQe4S7PDbmt6vsDQSRPhpa
         c1+eieA3UMsiIchuYZGWiLoN7vZxO5P0TzsPdalGqM0DaPaPUcY0GAKGOS92yA/kO66b
         UnNNTW0OVO9O83UM8eOhKLdNmvEfWh3Qk7OlA83/xTY2QLVd0uqBlMtHMhEVnWLwJJ+I
         jXvaw512ah6CF+PowS47NlBJiCSlKQdT2oS5yYvUi0HfZ5UjHiaQbsmNe6NlE5/Ixxv8
         qx08ImHy9yL6ykKFJUb0DyiGKeaPWBMg4pgBO+UnNveiwzveTngdxwQ8Ue+bG2bAr9gE
         VnCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069419; x=1796674219;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hlj2bD1pu80CnPqVDf7YuxxFuayDdGju6L1NBypYbs8=;
        b=FnpmgaX8uAksLTImyHMtd8znU2OgGUhqfgMc6zN3J5u/tPgahn+I2KiekjCQApQSUI
         psnU9ew/FVIv39k34x5ZeslUfOx/txf1+deTZDCcr3M7/ThUNj2SIewCN3h6gO5Z+Y/K
         5iEs3DVP5tlmH5seKvFuvwh1mtksXQJqj5Si7Mp9ZIlXIr0ryDWIatABLGGh3XbzevpV
         HWmq4yUaETqJKjH5IBuw5iZdolWcoennQC0Y3uOPub4haJeIj76RSIOO4Mt/CEvW7IXR
         klEpK65mV5QygoZ394AVYE8ISEp4vAyWSvBV3FMEZGYnGsO+aUGeKkq3G0uATf9qYvwI
         RMPQ==
X-Gm-Message-State: APuU4Z9TNe2HZXZeJ1NxmM1UqhQ+pJuEi29X7zMmRW2PhVvzLk/CnBBr
	HsmBRlJ9e662dLdVwG1pdlDUMy2jMqeOF2WrsoDm72XzRyJGzfe4ufRbGpScbrGBR2oA3D4nODS
	qPPWV7ICg34qCGdOR73SzG4AZaWqVAsw=
X-Gm-Gg: AZFdTZdHzcwox2C4c3ORTjxJMxeu73S/92mMkMzk7uszv7V0RaTG3TS4iye585sB8rw
	FSDb/1tllL93SXVUm7bD/grSJuNMacQ5oYhCD0YO/A5V9znl6MyTQpXOQwb8gxyaM5vkQ17oq4u
	eFiqAIfmfNqXZ/bQ6Se0jNYrCsxRHTXNcdcti+sl+TVlA2hN0oUh4p7qwwhB/EGXnWV1mOkUMpY
	81xPp+Y4GS4cLqOBn4xHoqNOY4FSIXBH4+VHH0wXhjuc5Ys43vQ/U1pwjOIaMbshPGjPERBplSH
	U3ftanU71clMqD7Ad4eG9+POM0NX0fgc/EaeO+eIXHky7B27mKeoGqHaiuFD5fAZ8hBCCOA03op
	cDFtYuI1j4MyMpxwqUY1TGH2cLO9I3MUma/JkLi9Zw7q14k0ONdyTmoptb5E+3L78TzI=
X-Received: by 2002:a05:690e:1209:b0:67d:c588:e55c with SMTP id
 956f58d0204a3-67df42cdb00mr12511889d50.5.1796069419078; Mon, 30 Nov 2026
 12:10:19 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130180425.150703-1-a.s.protopopov@gmail.com>
 <20261130180425.150703-5-a.s.protopopov@gmail.com> <sashiko-outbox-241768@kernel.org>
In-Reply-To: <sashiko-outbox-241768@kernel.org>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 30 Nov 2026 21:10:07 +0100
X-Gm-Features: Aa3M54qaUscRNI0jT9Q8E-HIf8NIejRSre3QtpLMqDZZdLrPjaoPFDh0t3fneik
Message-ID: <CAGn_itxngd3NsWqLK4Q8gWoacdCmOgfqbrr836AtAVRZ4piu0g@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 4/5] resolve_btfids: Do not tag functions
 whose callers break on a skip
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 7:02=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] resolve_btfids: excluded_by_name() omits d_obtain_alias() and
>   d_obtain_root()
> --
>
> commit 479ac467ac3a9800596af92b0a8c1b53839d7fc5
> Author: Anton Protopopov <a.s.protopopov@gmail.com>
>
> resolve_btfids: Do not tag functions whose callers break on a skip
>
> This commit adds functions to excluded_by_name() in resolve_btfids so the=
y
> are not tagged for fmod_ret when skipping them breaks their callers.
>
> > diff --git a/tools/bpf/resolve_btfids/fmodret.c b/tools/bpf/resolve_btf=
ids/fmodret.c
> > index 8fa63cbfd3037..401c9b7d3d80c 100644
> > --- a/tools/bpf/resolve_btfids/fmodret.c
> > +++ b/tools/bpf/resolve_btfids/fmodret.c
> > @@ -122,6 +122,15 @@ static bool excluded_by_name(const char *name)
> >               "aarch64_insn_write",
> >               "aarch64_insn_patch_text_nosync",
> >               "tracepoint_probe_unregister",
> > +             /* The error is right, but a skip breaks the caller */
> > +             "vfs_mkdir",
> > +             "lock_two_directories",
> > +             "btrfs_lookup_csum",
> > +             "ipc_obtain_object_idr",
> > +             "idle_thread_get",
> > +             "pidfd_pid",
> > +             "ksm_get_folio",
> > +             "__d_obtain_alias",
>
> [Severity: Medium]
> Should d_obtain_alias() and d_obtain_root() also be excluded here?
>
> __d_obtain_alias() is a static helper in fs/dcache.c whose only callers
> are the exported one-line wrappers d_obtain_alias() and d_obtain_root(),
> both of which consume the caller's struct inode reference on entry.  When
> the compiler inlines __d_obtain_alias() into d_obtain_alias() and
> d_obtain_root(), its clean ERR_PTR(-ESTALE) return for a NULL inode is
> emitted directly in the wrappers, causing resolve_btfids to tag them and
> allowing an fmod_ret skip to leak the caller's inode reference.

This doesn't look realistic that it will be inlined... I would ignore this.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130180425.15=
0703-1-a.s.protopopov@gmail.com?part=3D4
