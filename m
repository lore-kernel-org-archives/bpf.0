Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796432857;
	b=ksDes2uSkcVSpEXx/CTcINt1q3o0eNCWmqtPdh95qYgSolw1hfx3UpKcr2vKdSOPjV2D
	 0Sypdjyp+bAA2FhA+pP94Tly14OPb0Nc+/p9m8h3hbPJ9ztDbIxZeALT+X+mUJgs3d87/
	 8LAl5wh2/T2BVu5G+j4DXe0z8apr7nAPTx0198n3kZEkivXRNtHxlFIIGf94X97iCjg7v
	 XfpXql12PpSWYKul8wuVxX+D7y2M3SWhphYMLK55qDDzOa2bP6VUcnVop/jpVEOuDMUO8
	 mTnt/nYgbTSLGucIXzFatithHfWNxbh3aveHShkm3ZVZ1X4VoQFmzzqJaD+VRggUE0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Q2TNwM7Cc5HeW3s9LfufWTb+xpf+1IpxCF8B6Jtq3q4=;
	b=ToE670Fo4PVyJzJ7wzDC/mQerUDTIaYwWa93Ut0/kvipHAuGypJC+IwHTjGvR3qtP4Xd
	 nLrZ/7nKIz0T5vhluEDyt7e6Cim525pL/O42PUsdpgDehyh5QXQjMD1LhlH8+85OWcHU+
	 j0R5njorT9jDHo6Q5E/ci//l1lDF6Y9HnCWvvFXDJdZlqvZHL9eW2Ll+hKeMajrJaALWj
	 vVgPYqWU4L/tgixHp39hD43Y4s112T5gFFf8YaiYkjwRTQsxgUSalC1yd4uMjSpPIhxX9
	 /EytRncRqo36W9GkeA7oylXME18bWkSopkhYBt7VQWvXPgXUauVWRpaoiim/8fD53WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K6eugZql;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7DD606A32D
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 01:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D7DD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K6eugZql
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8a0522cdaf3so1035642b3a.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 17:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796432857; x=1797037657; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q2TNwM7Cc5HeW3s9LfufWTb+xpf+1IpxCF8B6Jtq3q4=;
        b=K6eugZqlMyV4Pnz4420FvsJkus1p9yPOcXKqsT4A75jaLE5L1XIjzGmsJaJTRIb9U2
         QgaMylIGHhG/plirByQtCowMITkwj7pnrPDpsondp+tFYvz98cDyeYvxPj6QuS3CX1U6
         MQXd71Kqhn0DTw+9vUKlxL+R2SvMVv7GXoaM8qUi+brvPywS2E8xNQ5fAHk0GR8S4/DJ
         NSJkZY/9AqgT6JWB3SOfVxAWJciu36oU7oJmgBI4Jdkfk5N1yCQMPln7c+S+DD+XFuJ0
         dA+/1aQMJYSVv7PCoIL6QMWa3QOhkSCuPbaTQfQsDefsKA8hVd2wCKFFItWZM5QrNd2N
         3ghg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796432857; x=1797037657;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q2TNwM7Cc5HeW3s9LfufWTb+xpf+1IpxCF8B6Jtq3q4=;
        b=WrUBiSu+VR6twJP+Li0vQ7L9fc+ouimSVPkD5dbL8CEGQZ2B3VpvzbN2mM5WueyEXD
         YPrSVaHaIAB2uU8LuG1ZaX0/GTQ0dpmrh/0TzjciC5XCgNYxWDNluNlcClWNwEG8MlHZ
         lKp4jpmvLQPdZ1Tgs5MRTuMucOvhxxmB33H+nGBai6MmvQMpfjsAJHMvjAdaTJqucvO9
         NUlBQh+rp+2pLp52PGFXCICHYZlQNQYem+/hco9oNLlycR/fV9s3RjvJJcaVrYIXaoUr
         fwUc/TKpsYcYVLDflnqN8GFZw7fjO3rvpPPJdCntZrKQWvRRmZp2pVaGYEtzq0CPmlj3
         2rbQ==
X-Forwarded-Encrypted: i=1; AL+hErHO92aCrUC3OrSjDQL7TsgDMbaJuTgC46diTlpTN7MEOOuOdpR5y9AhahgYydvTGCkJRLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtM0eR4H65Z6B9QB7UuCoCBp3DKgqwsnLXcdVGT0qeZuc/eGdb
	eXZUAU2XnQ1qnjI4Eppqi3sQC01xHKnQWxFMKQ101mRdCTrj+XkhzDUwVuOdsVOouy6601IJA2B
	0G/2U7Q==
X-Received: from pjbcp19.prod.google.com ([2002:a17:90a:fb93:b0:3b1:81f8:3b10])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:45:b0:3ae:6fda:78b1
 with SMTP id 98e67ed59e1d1-3b5e0698daemr2918303a91.43.1796432856122; Fri, 04
 Dec 2026 17:07:36 -0800 (PST)
Date: Sat, 5 Dec 2026 10:07:35 +0900
In-Reply-To: <20261204163412.988198-1-luca.boccassi@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
 <20261204163412.988198-1-luca.boccassi@gmail.com>
Message-ID: <axNi4aU78yaigWx-@google.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
From: Kuniyuki Iwashima <kuniyu@google.com>
To: luca.boccassi@gmail.com
Cc: paul@paul-moore.com, andrii@kernel.org, ast@kernel.org, 
	bpf@vger.kernel.org, casey@schaufler-ca.com, daniel@iogearbox.net, 
	eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, brauner@kernel.org
Content-Type: text/plain; charset="us-ascii"

On Fri, 04 Dec 2026 16:34:05 +0000, luca.boccassi@gmail.com wrote:
> Hi Kuniyuki,
> 
> Is there any update on this series? It turns out it's something we really, really need in systemd as well...

Hmmm ... ??

I remember Christian and Lennart didn't want the filtering
capability with BPF and rather preferred just a socket option
for all or nothing.

What has been changed then ?  Any context ?
