Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796847624;
	b=Xe7Mem1Q23/nv/1QTcWx7Oo5EMylVHEBmccJ7EH9vi4YieqIpC00Ms2yao8NcDlJgEiM
	 SkmMapeSxsBmVi4QETnCn5Ne6sAdDV2grzij9MLVhWdj0y80A/biSveur1fhjgXM9ZVyV
	 4nthhWAXF9EcYfYakYlKD69Wgg0rGKlCMam6nyN0s/ifoYKJE6Mxf87oRaho5H2/MN9c2
	 rT+PfYRlNA/rx6MvgjeCv2KIMiCvmuJkSjICfJUjPgIgha0dnI3E+ggd2rSVjML7TJGYf
	 6Qzzz9eR+cSIXJwF0EHef/xKitOXjT6X5GXYdWA3wz+hRqPY1May0RjNPsQwxFoTZzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aJG/NKrsBJv4JmI1u930pSjgb1Ky2h18X+FyDxn4JPA=;
	b=2yFo7jNaW7B+1ddOovoITqy7/4W88mo6ABXI/e3O9oagvY1YhiW1liI7z+8AfgPo+CCY
	 DhycFazKVP96JTAF+nTExTbXpu/cLYJ9gk/VkUX+n1gkl/ctaJC5cjj7UlHWiPlBVTSnO
	 F95/LBikLLOqMo8Ay5G+v4ym6lQzWzSk2W0GIWkVdv8uNFrGKOpGaMOho85oKYADo6IfE
	 ACvVcLceU6hH0JzkJkg5Uq5gh5proLWjrEtIcWq27z0jBj1GapPN5tIYAoMgRvbcWoqjm
	 b3V6FA91uMFbU7c/drImJz6e9XSbkObinSM1iB6rG94N/i1hQtqu/tdl9jf2JhUjvIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=JFhdqVQY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4357F606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 20:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4357F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=JFhdqVQY
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0621eec70so12310485ad.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 12:20:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796847624; cv=none;
        d=google.com; s=arc-20260327;
        b=jfDbl8XvfSV92s/kMGSHOo3UNdDdC8SMGMIvKfy8txR/kuStxJboP4wGO/5CTWTrk4
         CpWusZG6fBWDhmWuyzZWojivPN/goVAan3RLLwH7BAvTH78q69EUds2WmpdBJ73eGgvl
         aksQBybviB4bk3SzQ4C0pLYIlvhX+kANIQz6E+VVuss8HEvh6LKlfXZElSLsbORvAMce
         gzxAkT2MPcDFlSS2huazfSXQUeGOPHhqFMcoxqQPO9BsAlrjBGj+gMgJozhwzRpMlPpy
         2S1C9QXb9jiwuR3Km/Z3dpBWldxs6ksh9TYL9hsF4aGqNY7u3Ff4T1Lhp4xFfFkxBhQM
         9AaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aJG/NKrsBJv4JmI1u930pSjgb1Ky2h18X+FyDxn4JPA=;
        fh=t6LjSORC5tHPC3f83eikzZTJk3utPgopbC8ygdwTXNE=;
        b=TaLcvQEId2SoXDp44ZS3YP+ILGTrxvck2q7awECrjwI09+LMcOuxU2DVrqrwDBxgeQ
         bbL+NFgGVGs1fqXoYIluuDjqS8vtrpyrg5WdnHFenTJu+LFZbcRpgiRAf5e8NBQl9TWA
         Me3a9x1TQ5VACFJN35tVnY/1mZQ3ftbXPTJ447iUS5Irm9ynouPzQdwOI82YzOXhrBsb
         Ee2aIn864WhyLj/VCpNaO3OOg4xlC91Lk8FYTNNnD/2yij7wClDoMyszHUMms7TpkSNM
         NEoQvPRNwoCoU20u5dNnJOKUM4EVWDB+3wQH7NLhYufTq9OIKDVPgolUridFLgl0eJGy
         UQyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796847624; x=1797452424; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aJG/NKrsBJv4JmI1u930pSjgb1Ky2h18X+FyDxn4JPA=;
        b=JFhdqVQYmtVkA8lB0trpFjhNr2azYUrE4wH402YPt/PXWqi9yqy8TB1J0l8nR4ep5w
         FG64RDkqjFIYVTnhSCFeLEX4bmDhtxzIvbxrsjJGyPVye2FIRcK/DxHzspG3wQGaQmPF
         vhgwhQBrO69/YIh9AKdNl4Vq2BmqmhqKX3i/IWdaV4PlBquKiG1mIjSv2YXGqv9xeHTw
         FfE1S5l+1V7rSnZeNEXM4yvd7Nj62I5WlUuHpUvHUgmyKWNjxlGA8FQ4f9qAuanJSQqX
         AmChUVuYllqAXfO6EKyFVF4NoIKecgvr4WW0OT+eLdhoPcbPAQKIrX8loq1+HAw//gAD
         Oj3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847624; x=1797452424;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aJG/NKrsBJv4JmI1u930pSjgb1Ky2h18X+FyDxn4JPA=;
        b=Wu1jda58OUhQxSorVDZ6LymLQubObETHBjKzMrDUMgNMYPqhChzhiUKcfzilatlaXC
         qHZvBQg4We1T0m3hOm22UFgFtlHvtqi8la3xCTknHTK0t3ZM6S/yBrFiokbd7CtLzgKn
         sVE4lnV9PybgGxmXmtsQbh34CdSS6070DYK3IMZHDHiRMYUv4TgtBi17RcWcev5jYUw7
         ZYLQ0VKSa+qCsBGV4UGEU+QgoejCtfGp5+gUCG5Vt3x+jbmnC8qErjutY4lUMevDZx47
         TuG2tTa0zxIqfLl76mrJTM7OeO159B3799w9YFmDbmecCIfufByWnJ0igh1NlsqbIHJd
         Guig==
X-Forwarded-Encrypted: i=1; AL+hErGL9cQHqXTYY17MEK+7Xw9mRbbsAsT2x/x6ZZ6/R1XVDkyFIXi2qqc8dEHufKti/Qj9Jww=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjWYy9LJ1hI8VmY/3knTNHaEWq4DEYbxJBNN2q1ss9lZleXEiQ
	S51caJI5mdrwmgCtnPp//omEC/q5/5cVSPL3d1Ml8aW3EbwQNW8D79Gw6OeXztE8rykzRan03Gi
	quXVfId7iUgtEgFqNW2rLcrwn6uhSLJTs/UY4MlgB
X-Gm-Gg: AZFdTZfBaJSw/PGwJHrbhdT2Q7AQnbZSwyiik4wG+zH2bTY7JEG6Tm0tk64N7ZCzuFa
	iAWK1s4gEcCPoCgvtRnlZkfiE/Q3KkGRDwYPZNffd+2bZTKn+9jdBPEzznzjz8iaJEUVFPDpOZS
	XMc+hMKP9V4sLeI8MNeDoU1c5qCTCnlMC0pASytTo5/njUTpQph9hHBmDWB3B81XouAdUQCmnt5
	bClvEs8B/kNjpHgWr74/QH5KwhbGz3o1irB+97cd+cUaZfNeOUiNp5YZnVIh/cuaaPIRY9a3ImO
	XP9xcCrEmFqeF0KQS8aiNDBbcCKTY4dMFBM8zdQQB3GnFQRhIss+hdvq4JZhIlnnG/JPSu24pZR
	5FNBvIUaSv4E8l3/07yfuDUBogOwKe8bOhO0j7oIHVjfaVAriVSM2QUHVzSZ5NplJjH2z
X-Received: by 2002:a17:903:18b:b0:2ef:e8f2:ba28 with SMTP id
 d9443c01a7336-2f42c556443mr41160565ad.36.1796847623729; Wed, 09 Dec 2026
 12:20:23 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207114433.2340643-1-caixinchen1@huawei.com> <20261207114433.2340643-6-caixinchen1@huawei.com>
In-Reply-To: <20261207114433.2340643-6-caixinchen1@huawei.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 9 Dec 2026 15:20:11 -0500
X-Gm-Features: Aa3M54owmuuIIyepniIMywp02yzFVEgISTaNeLHCMQ4McxfLNFCSXuWc4EL9DAk
Message-ID: <CAHC9VhRF-8_nNWYGNobgMsXKXTDMwB63gugN25PTDNCgJWvr8A@mail.gmail.com>
Subject: Re: [PATCH v5 5/8] lockdown: drop an unused include and move lockdown_reasons
To: Cai Xinchen <caixinchen1@huawei.com>
Cc: nicolas.bouchinet@oss.cyber.gouv.fr, xiujianfeng@huawei.com, 
	jmorris@namei.org, serge@hallyn.com, shuah@kernel.org, kalevi@kolttonen.fi, 
	maguicai@kylinos.cn, linux-security-module@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, lujialin4@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 6:13=E2=80=AFAM Cai Xinchen <caixinchen1@huawei.com>=
 wrote:
>
> linux/export.h is not needed since the file has no EXPORT_SYMBOL() usage.
>
> lockdown_reasons[] is only used by the lockdown LSM after the audit data
> was removed from lsm_audit.  Move it into security/lockdown/lockdown.c,
> make it static, and drop the now stale extern declaration.  The existing
> enum comment in include/linux/security.h already pointed at
> security/lockdown/lockdown.c and becomes accurate now that the array has
> moved there.
>
> No functional change.
>
> Reviewed-by: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
> Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
> ---
>  include/linux/security.h     |  2 --
>  security/lockdown/lockdown.c | 40 +++++++++++++++++++++++++++++++++++-
>  security/security.c          | 40 ------------------------------------
>  3 files changed, 39 insertions(+), 43 deletions(-)

Acked-by: Paul Moore <paul@paul-moore.com>

--=20
paul-moore.com
