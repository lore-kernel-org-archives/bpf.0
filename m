Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311361;
	b=WFInaz2crpOVqsIGqjrhkDVazi6+HHF8LFW+tWSRkwuxyhGgafG3dKSyUqsgkxD9DAfv
	 zM3DRW1U8rBjz0KdaK2CUF7caZrIuVGQTM5nTzP+uqD3fnJ9cKMBhoF0EI1u1vgtHKKtO
	 A5ToE5CcnsQUhQ7isqEUjY9HVAHUBgCPmSIBsCjsZZ4uc//0kKRH7zYX0UIbzEP8/H2mI
	 Vfsvu2pztCO83WSRTjqwxz5IRUaiXm+h5BM4TfwGpCLMaW7w4ImCneXYGR9lgG+Wyd3NT
	 rFsiVaLgNKVE4w3TKSyLJbyXYLj1L6073jKVje+N1BcFKPU9uX6p4b6CCus8NBzJRoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=k0j8poGhhO+cB3HCDhUkwZdf4PqyUjGMvwyk5XBinG0=;
	b=w8gmn5M/Ctd/v5h/D2uj/htj43e3Ud1kV4x0UzG4jhQhm31MP4+QFCY7ZTsCLnf70RHh
	 DbrEDM5uFcTrBZXsglBSwVoLvBjjORS8JCI0TDaZdBLkGssIp4DRJ7AxLXQWl640NCcQO
	 LmfQ2q061lsG+O9R6aNws/ORfsBPu9c8ry/IiWdQuY1qItTpPB/6kYekq2T05xofZb5yD
	 UoCtUwsDgI4vupv6wntZqChBA2lxXwWcifpkQG0Zq3wP8wlAwmbEpc6Z9T4N+vIUQZ0Bv
	 LcrU4bqfG4Z62/nx1feZuDqU46RyqCTke+3KmYVjZkXeOoTLEdcLr21eMNo9YBvnYfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YcaUZ7Ip;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8735606A33F
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 15:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8735606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YcaUZ7Ip
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so94840975e9.0
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 07:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796311357; x=1796916157; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k0j8poGhhO+cB3HCDhUkwZdf4PqyUjGMvwyk5XBinG0=;
        b=YcaUZ7Ip+EV299qK1bGFM/XMbjbLZssOzMSObxocs1dA1EnukmOsVSDa0PARdZQoOZ
         bdIK3B5Ldud10jwGdKTL7lvxy+2x/z4iKScHl68ngYvYiN6Jdeu7Am7uP/QNYHnIeUnZ
         Wc08LukEiF76EACFrDqEOn0A9ZOzCzLZLv9WPer+Zo8xvqNrY/kvFlgvEc0yfps93qvB
         Lo7d6CHc/VfKegr8kx+ZwqszN1L7G+a22ue3I5p9NPuPxJyu7W2huycdxnlEtc4Ag1eD
         2d5Wr3Y60USuBT7LQDI+y9UB4narB3odtjxg3xvKVXYRxyHiq/RUEuIadYAC70GclYm0
         d0xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311357; x=1796916157;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k0j8poGhhO+cB3HCDhUkwZdf4PqyUjGMvwyk5XBinG0=;
        b=kktj/xJ7wQEsZ7HDFagp9l23eYjrKuWU/JYSpIQ3kMOzNAoXNn82khH1B1vCLoimBj
         bHGSaiIjvPRdnvx6qT6TUyD0/Lqk57jM32OMkrlwoWugNAs0dvvLGo/dzvFRQw2dcrzA
         zjypbm4kXRFNTKTsUD0f9TQNPUYNuoVz6zNN0TjjHJ9RqJ74k+SAP5euKvOsRjM6sA7Z
         SmYAacgur8+goCudLYMv/kyOJy4FUFxUssfawGNt/Mq3Gz62Fd36bFlGB/Nmnf/cZvxx
         kErO4g7FjxTetYSI+4ZCCic2+xSKdsrgaz2e8AsdcYIZSnYitE3SoVHDnGliATbmUrXu
         fbtQ==
X-Gm-Message-State: APuU4Z+JFgzjgbF9ZE7R4/Hq7VGlbSyhTSyQX0lxNIQVhFQrxKDhQw5o
	6h9p7GignAdYIjzFilLh6/XeqG4wxgFoqY8x9uyW3PseHt0mH1vgT83tGeG+Rh+L
X-Gm-Gg: AZFdTZdTq+4UwXqXDtqCQxWLkzb3GxX9nFkEQhBIEDWhPxoO/elbc46EdFq7yg0WKBD
	KTo+vzWSsN/CAO9341YVeniOvnJa/VQuhE3fv5je07IlPQBm2dzG797DmoatHB98hCktI0POeqL
	WCvP0n2M6p5fZ6lBfksY2kQoUp71UQmz348VipYbNq3+xbYCXBBF1cewdWaqkRIwdyIyJ81uM2V
	ZHEMrCbTxavNq2mPtACAcw0yYp7ZvLHai/KkpLMmqEhks/yR5MnHKjADUYVYTe+suJJBXbtKvez
	u45anqrs7W1hsRbhUR3q7czCGU2cQCr6ZBSJ3zfJo1cAWOVp/yL6pEKfmZANdOKTB0poSSApR0K
	qTBC49VGZFjV/JE+15sqQhVLyvzHrdDE6dHvU6ernu4DwOxu7plPZAeiGT6B2t1oBMnL7B7AXQg
	WEbMGpQnHLBZvhShziIN9Wu+5vwmCW6J57TEXnaeFMrM9VUX4jhC8wVHHZTXPKY3pbdOBu9frYj
	3CeWk5u7uXV9uJZzbHuJVBA8lMnr2r1SzhsIg1GThdisnLtCRhM8L2kjK1fXncVmMSkO6/z/vn+
	oe/8guY/48hwzf126OkzZ0o4O1iRhNDRgY7h
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bb88810b39mr910171365e9.22.1796311357281;
        Thu, 03 Dec 2026 07:22:37 -0800 (PST)
Received: from mail.gmail.com ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a680355sm70820909f8f.27.2026.12.03.07.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:22:36 -0800 (PST)
Date: Thu, 3 Dec 2026 15:34:18 +0000
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH v1 bpf-next 1/3] bpf: Let sleepable LSM programs attach
 to six more inode hooks
Message-ID: <axGL-mKOujj7q7_t@mail.gmail.com>
References: <20261203134411.1092433-1-a.s.protopopov@gmail.com>
 <20261203134411.1092433-2-a.s.protopopov@gmail.com>
 <sashiko-outbox-247902@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-247902@kernel.org>

On 26/12/03 01:54PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] bpf: deadlocks on iint->mutex via bpf_ima_inode_hash() on new
>   sleepable hooks
> --
> 
> commit c74a8d22d2a0ea129adadaaf835239097c8412ae
> Author: Anton Protopopov <a.s.protopopov@gmail.com>
> 
> bpf: Let sleepable LSM programs attach to six more inode hooks
> 
> This commit adds six inode LSM hooks to sleepable_lsm_hooks, adds three of
> them to d_inode_locked_hooks for xattr setters, and blocks xattr setters on
> inode_copy_up.
> 
> > diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
> > index 1e2acb7581e70..62303210dde91 100644
> > --- a/kernel/bpf/bpf_lsm.c
> > +++ b/kernel/bpf/bpf_lsm.c
> > @@ -340,18 +340,24 @@ BTF_ID(func, bpf_lsm_file_open)
> >  BTF_ID(func, bpf_lsm_file_post_open)
> >  BTF_ID(func, bpf_lsm_file_receive)
> >  
> > +BTF_ID(func, bpf_lsm_inode_copy_up)
> >  BTF_ID(func, bpf_lsm_inode_create)
> > +BTF_ID(func, bpf_lsm_inode_file_setattr)
> >  BTF_ID(func, bpf_lsm_inode_free_security)
> >  BTF_ID(func, bpf_lsm_inode_getattr)
> >  BTF_ID(func, bpf_lsm_inode_getxattr)
> > +BTF_ID(func, bpf_lsm_inode_link)
> > +BTF_ID(func, bpf_lsm_inode_mkdir)
> >  BTF_ID(func, bpf_lsm_inode_mknod)
> >  BTF_ID(func, bpf_lsm_inode_need_killpriv)
> >  BTF_ID(func, bpf_lsm_inode_post_setxattr)
> >  BTF_ID(func, bpf_lsm_inode_post_removexattr)
> >  BTF_ID(func, bpf_lsm_inode_readlink)
> > +BTF_ID(func, bpf_lsm_inode_remove_acl)
> >  BTF_ID(func, bpf_lsm_inode_removexattr)
> >  BTF_ID(func, bpf_lsm_inode_rename)
> >  BTF_ID(func, bpf_lsm_inode_rmdir)
> > +BTF_ID(func, bpf_lsm_inode_set_acl)
> >  BTF_ID(func, bpf_lsm_inode_setattr)
> >  BTF_ID(func, bpf_lsm_inode_setxattr)
> >  BTF_ID(func, bpf_lsm_inode_symlink)
> 
> [Severity: High]
> Can adding these hooks to sleepable_lsm_hooks deadlock on iint->mutex via
> bpf_ima_inode_hash()?
> 
> bpf_ima_inode_hash_allowed() only checks bpf_lsm_is_sleepable_hook(), so
> sleepable LSM programs on inode_set_acl, inode_remove_acl,
> inode_file_setattr, and inode_copy_up can now call bpf_ima_inode_hash() on
> dentry->d_inode, which locks iint->mutex in __ima_inode_hash().
> 
> vfs_set_acl(), vfs_remove_acl(), and vfs_fileattr_set() hold inode->i_rwsem
> across their hooks, inverting IMA's iint->mutex -> inode->i_rwsem lock order
> and causing an ABBA deadlock:
> 
> CPU0                              CPU1
> ----                              ----
> lock(&iint->mutex)
>                                   lock(&inode->i_rwsem)
> lock(&inode->i_rwsem)
>                                   lock(&iint->mutex)
> 
>  *** DEADLOCK ***
> 
> CPU0: process_measurement() -> inode_lock() -> ima_appraise_measurement()
> CPU1: vfs_set_acl() -> security_inode_set_acl() -> bpf_ima_inode_hash()
> 
> On overlayfs under IMA or EVM fix mode, security_inode_copy_up() can also run
> while iint->mutex is already held, causing a single-thread AA deadlock (and
> normal copy-up inverts OVL_I(inode)->lock against iint->mutex across CPUs):
> 
> process_measurement()
>   mutex_lock(&iint->mutex)
>   inode_lock(inode)
>   ima_appraise_measurement()
>     ima_fix_xattr()
>       __vfs_setxattr_noperm()
>         ovl_xattr_set()
>           ovl_copy_up()
>             ovl_copy_up_start()  /* locks OVL_I(inode)->lock */
>             ...
>               security_inode_copy_up()
>                 bpf_ima_inode_hash()
>                   mutex_lock(&iint->mutex)  <-- deadlocks
> 
> Should bpf_ima_inode_hash_allowed() exclude hooks called with inode->i_rwsem
> or OVL_I(inode)->lock held, or reachable under iint->mutex?

Yeah. I think I will add another patch with

 static bool bpf_ima_inode_hash_allowed(const struct bpf_prog *prog)
 {
-       return bpf_lsm_is_sleepable_hook(prog->aux->attach_btf_id);
+       return bpf_lsm_is_sleepable_hook(prog->aux->attach_btf_id) &&
+              !bpf_lsm_has_d_inode_locked(prog);
 }

as it might affect older hooks as well, not only those added by
the series.

And then add the security_inode_copy_up as an exception (because it
doesn't look to fit into the d_inode_locked list).

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261203134411.1092433-1-a.s.protopopov@gmail.com?part=1
