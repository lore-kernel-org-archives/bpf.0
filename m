Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796433315;
	b=Jp7TQe6PcVD0iGVe2dNGVwAWac2vxCx6t+aOGmJ1JZpRKNQkUjuX6VVRveyEe9+UfrWF
	 YkDOZfxlUxyTjVip3yr1QCa/gA+1PZA0JeSz5oSN3k3L7awWYMzUA5N2z1mGDRAzC2ucz
	 5HWC/ImYc1ZmFxCqUF07VshTMifsdN7Gi5oCT1JYfG62b/rAIWE9iUFxA0VMNtTDcQNMf
	 QR6Mod3+wWMDbX54dy8D+3hMuxzxWzFbCyW82mIShoF0ZHwBr5AJOA0IrVbVCBFp4zAge
	 PawLIijf7XyCdKx509VuHhki3UXuzOFEg2lk7g1n4WHgWRsXcKItdyD9iytfJCWswSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Y+iSK8AxxLMe5qJNC0U2966h5eCqPbzl+rm+0ltELSs=;
	b=coUktt94OaysLOuQteiOEcH6ch4fiQqBSlbsv3lRO8T/958UUmCto91Mtonuc6dDfYb/
	 u3FTpIDKCgMJDFVGSO5+Q0gsQCatbpnTsS95/lG81vAZOqmjOcI25V41qsJ99Tye9zhtY
	 tMyndpIGzscsIIMm3zlx2f2w+SkBsfB0Zj2G33JnBqRA8iNPslEQEE6q7qfZmOpcbMy9P
	 4h/scgK6qm5GeNrNbbQVEt4PsFSK+lxPljHI5QlqNVgtWJVkMYtjq3goko8Lp4AkedWg6
	 105ws2NVkcrD9QQN29jOf2oquJuOObbVVPf1dYdDj4/a+dwA2d2zF+ej11oHG7/Fibg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m91yBdCK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB19F606A332
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 01:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB19F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m91yBdCK
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4d86f5328so11469457b3.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 17:15:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796433314; cv=none;
        d=google.com; s=arc-20260327;
        b=CpCyjYezbsAFUxDnfJilYhYyNQj82rwE090mo1nMYwWyBUFC/XAs3X/T2etgnpsYlN
         qM9fdtFrREy6mqrqevAXTUv77UqvcM0kbhWNUrW8cyQiAu+JiClKPNOy0dNK5ZfgG/1+
         skjZL1TGOwsE/Dsk9eM2oFDoZGjwdmpMbRyKVQUtu5mvNQgQzN87e7AYgk3Fv/7Qi7+F
         NQJIqrv8tY/y2+AEiJHNmFihJPs7P7RVO8zrP00FPYmak/m7kVtYDhjYxHE4wae52XQL
         Laz4pp3J9ne/PsE6XTbB6vH2KR8JFMSVAjikrX9963+Mdz2enC3lw9owY2oCND3hTZHP
         GvSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Y+iSK8AxxLMe5qJNC0U2966h5eCqPbzl+rm+0ltELSs=;
        fh=6/Ftq2rBZfXyV4WE8Uf+Qob2WpRG7JHQTbJKYcKSbkM=;
        b=SX1bF6n84urcsScFSNZMmlJkjapbJWKunQEA9jvjW4tbpFzSFYY6g9l0hOve6V80je
         cGHHN/oWJbW1XpOaRQUXY+ur1g6VWkHPgPtCrsoz871xrlubH/JDJLgm3ykTABCUa5hf
         JUNfwhN0pmsS2287E7qhmk+KqxWHgjHXJWrssRrmmmXxNjzo5CKaH5eqYJav53Pa1mvR
         75+/MotadGBTNGtUxLQKIF979Kel0GIs93RA2kNnLZVPshA0EkDTIUfbdwlttFLWaSTG
         8qWbD1KVi5fkLsto/EFB2Kh+c3GcEy7rx6bOg3h5kO717zo9W041n+fjbX6tftzEXa2R
         c9iQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796433314; x=1797038114; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y+iSK8AxxLMe5qJNC0U2966h5eCqPbzl+rm+0ltELSs=;
        b=m91yBdCKKwAxoTyvs6UHLbObT6gO10JJwwR6RVCNCYLxoLjlMD8scS7tfNexW/Nidz
         XRi01Kh7cXe64F0jGzYbjVRXUV00dXEmI3bc+j8tM/iQSSZaa6Pb9E8dzbdCznybGgZf
         /cU8unVdeDDDLyjQ/X6snz5IhEPb65+Br24qPz8MnAf3/18+MNY0wn7usJ1FOiRdTmI3
         NU3/cq2bkgNd71zSxPeXMbySHMRZ3caPPYuXfIyKIhQvKag03kaszYzUTNVbWAgwVK0r
         KcdvlEtYSZxYnspUimqCYJ0HuXK19nxqmV0SQdZP1yuvdwVtsKUzGRA+5vQRWUogppY8
         fEDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796433314; x=1797038114;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y+iSK8AxxLMe5qJNC0U2966h5eCqPbzl+rm+0ltELSs=;
        b=n7MswVFfZWsKM6kfg0sGxlJqurbObxq8gXTc87m8taIN/yGof0zpb7mh9EPwjTzcyq
         8haLhRuXT14B8p0ZASZYmDC2vzUgFYpSf9TXuql6D32lvsTdT/Co+VpiqiCY9lCKxrSc
         ql/C1dQ3zO/qIlFiG+sLtiDzaWmowsR9zzy5h98IPSDLN7WoCxmd1lhL9JvCL/lq/4Ch
         jBmzH3wukypSNbHVGIN7W9Bsq6PWjNaNf17Gcm9G8UTFBxPgK5FuCgrz92/W0NwqxTLp
         gVOUDKo7acXhX8Yz6/rQoSxiTU64+i4l+vHjkgk/WLO9BAXfl7bdF80FtRlQ4RnfLDM1
         yi7Q==
X-Forwarded-Encrypted: i=1; AL+hErEYhv7BKlUKOmx7qTwD0WXNj+G+GcSI0y6EPfm9MYItXaR8/145yAccrpA9Zw71w2NJGsw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhBtdyn7qtSSRvetnQrPAG7k+bYM5nJwtwPQUIOpwZlHlwqmSG
	TNUxHpAUhacVDXVk5mrnA+EKtTJKTG22vcGjiGcgXDz/boqgs+jwxLJo1gB5chDMAUIFc6lkaZT
	C/cVHd0sKU5jrMYo13P3b6js1hqm6VOA=
X-Gm-Gg: AZFdTZeACMbjQ3nNlLGn1yCXUpxCX7BFJOKiIirmtQt7wA+0P3LXqpZxMbV0vK+fFsZ
	L0KTjmuI0M/o6mpyAg6WaUVoAnM2oyOV/S2o3tbeTqm1iFDnvUOch/c9xL+YHVcYAGDP+6qpFx8
	9k9872f9Zno0f37z1ONrhNCQhQRwg1Ah9rw+1wDujOtf3rA8P0DOT819vh0hdQE7OBgbVQeOyj1
	cg9kRKL1MdPiSnzZGz4jx4QWgl3J1cyRirezAh2D0/ovfzhGnN3iy5sfuFQKw03c7OALDmxRUJv
	oKaEejnpkc+la0uvZZDmlw2d2z/KJY/iZL5GTIC0RAFn3H+UMM4lyM+jKYNFW4frPM6ZJd3NhP2
	AL6dh8AVguSywxx8O4gy0euEvyLO/BanrQySSLc5iXOAoO9tS3X91bq6pOKvgbc6hDHrQkLA=
X-Received: by 2002:a05:690c:297:b0:8b4:f46c:cc71 with SMTP id
 00721157ae682-8b660d6c0a0mr20363117b3.33.1796433313858; Fri, 04 Dec 2026
 17:15:13 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
 <20261204163412.988198-1-luca.boccassi@gmail.com> <axNi4aU78yaigWx-@google.com>
In-Reply-To: <axNi4aU78yaigWx-@google.com>
From: Luca Boccassi <luca.boccassi@gmail.com>
Date: Sat, 5 Dec 2026 01:15:00 +0000
X-Gm-Features: Aa3M54ppRiXUuIj-pXBHITY8LVb-ZuIOesnflNuX8W8gOnCZMcY0KW1Tx1IFv44
Message-ID: <CAMw=ZnSRLFGrvOQ+sgfebvq9cAg0qAc88P3_RyUJase6Ktqjhw@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: paul@paul-moore.com, andrii@kernel.org, ast@kernel.org, 
	bpf@vger.kernel.org, casey@schaufler-ca.com, daniel@iogearbox.net, 
	eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, brauner@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 01:07, Kuniyuki Iwashima <kuniyu@google.com> wrote:
>
> On Fri, 04 Dec 2026 16:34:05 +0000, luca.boccassi@gmail.com wrote:
> > Hi Kuniyuki,
> >
> > Is there any update on this series? It turns out it's something we really, really need in systemd as well...
>
> Hmmm ... ??
>
> I remember Christian and Lennart didn't want the filtering
> capability with BPF and rather preferred just a socket option
> for all or nothing.
>
> What has been changed then ?  Any context ?

I wasn't part of those talks, but what happened is that AI tools
figured out FUSE exists, and our security issue tracker is keeling
over :-)
So we really need to be able to install sender-side filters to stop
certain types of FDs, like FUSE ones, from being sent in the first
place...

Are you still interested in this patchset, or would you prefer if
someone else took it forward?

Thanks!
