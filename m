Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796867222;
	b=iigMxf8K7ZhKU4+rv3zycX+8zIRZsAXMulWG51fN6QKVumXEEqWQ01wbEqSQGy8Dy7cl
	 7huzTa3mVTZEH+WhkmdMJZJVkT1o2JXOtUyPp4fFkkEv9/TeIvxaoC9HFTZeI7IAXrgpv
	 wXZc2DmJNRQIMgSALc3Ss/3xgP8KulXqICNW/pQdRE0ZfbMmkmOnLjiOdFKlynXAH+JiQ
	 wVpjJ8MVByfLg/jQCTd1gtvKq1k5W7eIsvErBX5oYPVoKTL6WxueNunOaP+6mIzIroqX1
	 aQjZcV7xFQ1GCCLBoBQW8ax1ELH2XS9rXmBvHRo68C5FFcc/2TaWpUr808QVUZ8O5AQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=l/75kLI1jHSMXZBbHp+Wb2+8MrD6Hu+hopj+n7dxBrI=;
	b=pVH8MFZbH3Jf58qrLAuupZX6uVK3xzIIDJX5E8bCjzwbhsd78m/KpOIskLhuJ0szBxOq
	 AH5gE62yDVMAcyL0GiFwOl3d+ueERwlkzjD/zPJmRreS2xOTllUtg5yLj5S9yO1x32BWK
	 wwTfe8iTfbt1/pkRsuEc2E1uVLiXNLFOPyR5WxLCwfloDKYoD4nOzqtfpPXkxlkoSdI4e
	 JvE6RS83N1nTe9bn13996rDAk0oUHzae24EH8D5b/eWjWeSYsE6d/uvcRmLrSI90jVUKq
	 74gU5Jv0Vje5U997HYr8Bci+Gt+LUIby+1bnWOMHXOiNEsjCiSZYDH9p2tVulN67Kgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="Av9/q82K";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62C4606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 01:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E62C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Av9/q82K
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce12248de51so65546a12.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 17:47:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796867221; cv=none;
        d=google.com; s=arc-20260327;
        b=afp4YPRR5Pr49VKvckPZU5TNjKbS7kHGI+NUNNBQByDtKNoFrb7Bm/kXVZViHNwehp
         nsG2V0UIzIPZ68P65vbD2lqMVEB35OJhvJA06ejeZqKkaMuhl4p8gMOB2VuUJqALj3PZ
         bKEB3haunBfwKvEWBv2a5TEuOWEPjjrlxIjihFd7jyIhEtVO+ga6cmWeITVIJshjPOpg
         bfRDl6QVZYXZ6LcHbPA4kune2ymvHCuIWDeLf1PK4sxxLAIjABGegiefRWrReQxUlWjb
         0aob8u2V91yRqUD+QOmEtVAIBcvKd3CyH7caNCtT7eXVUV0uSE9XQg0nBacgTDIAuDC2
         F8aA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l/75kLI1jHSMXZBbHp+Wb2+8MrD6Hu+hopj+n7dxBrI=;
        fh=Cep9qvjokgBbR5IEq9fIGx44+9D70rKbthTBNbj07hI=;
        b=lo4+1rFVZAiAC1ZHd0pkhjkubOT6jtUE/iSCHgWI7PSf882fKhv2seFcCAB0a7nD7F
         ndwtfsGB1mcHhEzv6x5BaxuulvDF+ZjNmK7OozoRZQg3Kw44JPOTOxouQFwGSSfaWECJ
         kW2RqMYOKu1lLpYpplKJDnMTVGg04sQpQpvruRvz0K7WK5oUgZhUM4sekLpXwE1HQbe7
         Fp/4fQUbdqG6uFT6gn6uJ7Pfk0mYZ20v+gcFeaqIzpgkEytF9SAT81JdfduwPRxYH4Cb
         rJOj1fA2vwMChSsI0Mjbg6QpQpQSRZfEviFBJzvFiSL3u9EN/zPr3QGjMHayWF9oBjmz
         ulqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796867221; x=1797472021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l/75kLI1jHSMXZBbHp+Wb2+8MrD6Hu+hopj+n7dxBrI=;
        b=Av9/q82KaSpOiVMfR9CBKl9dWBSMyDxbco5irQ40VflrmAdsRI+CwWFe8pktp5vhoe
         odVn3bLPde03RIzOgVNW5zmMMECAN7bZXM5XWH97lfaZ1exkKi0n6/gCNbfkAnWuvLMc
         0+1sdntxPycBV5YW9T5iizV/0yNqBiJR1lN0guI8Q/Y7Muas2vUGQQBius7c2YUfhqoI
         L6CVrq1AQu6dr7BFrEawK1uCHpm95KPKAu5Uf1dXkEOBjZwzbZLmQPyr41bM2PDx/2fM
         JFTc+bQ6BYv4OwKIERdNrF2awhfC5Y/FjQsHp9if4tXxSxF4brPGhyfPzILVeLSWJ2XP
         huoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867221; x=1797472021;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l/75kLI1jHSMXZBbHp+Wb2+8MrD6Hu+hopj+n7dxBrI=;
        b=D0KW6rZmRt16L5sD3oXQYJ+RhKeAHmQydO09v4JvFcT+PgjGnSbpLoT3pybZHqseR2
         WyGs91qjryir1KiUGNa16nk6bRjgQvtEelCWzhM82BUezVLE3scMAedM3HN6rXINwkHa
         dxvKcB6Ore0pe2ARU+ohh6RsQ4QEw+T6y5ljrE7rA3c6Y5QmbQV078hbuEkRczTKbK6n
         PP0yegRQL1FztnBgIe+WJWU7lk9EaGa5Jtsn2cxaYKpuAG3zNi1qBzmozvGYl5JEo4cU
         sLs1AqyN6RhPo78mAvLQvQ022+tsUNNi0niShn/DiC4N4n43HayBBTnC+GPPomle4c5e
         CtfA==
X-Forwarded-Encrypted: i=1; AL+hErFkithDSW92g9s/U4spFsmgpqlll7q/kLTTjm4dClbj6b5kuwYNeFeThsEw37wd+fquj5U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GlYw7Selxze5C/YnD0/kimjETOxufcKNut/TK/KI24b5c4RCp
	nrh/4Xg9gV2xBkReI4jBltj1MXwrDq/B/sdcioL5F2keeFfHgqZMRpg24l/FT2372r61ERDboOW
	MYpz78uQYisTlsz8nCYS8TS+VXE5ETVqvi9JlbpqU
X-Gm-Gg: AZFdTZflydhNOGULZ36Eu0hmPtstgnefA5R9Z1ObIzA9RwaBnevCjDAiCdzytL0E0Ob
	S64V4/LxEXhtECzyvNnbIrxQzUgpIGqs5WLNCCcm0ipGM3UlDIn0IG/lvK4w2Rgs9KDz/2qXdbX
	6jOT8ObvjULDWgkNx8YWO5sIev1GeAxaIoBZA69Y5rwSGGHXf3AqJK0Wbc4paWLVtBHBfk7rLuC
	7AKH2qHhGdUkIspZ6jQ3jDtlSVUapTMFPXTtnezWH+kWpK/wH9z7Fd/2fK25QkqkfxHWBxtXuDB
	r9d2TXlY/Ps4/eMg35aRdhJ9VL8DgVtfhdFaxGE/P0YHBdUiiG1ACRJn+whRkl45d9tda8aIjRc
	6RN4QRxhulJQxhXu8HRr11n2ywluJuGnnV+E37aIerf8Ob6WBTwIeIcuq1oxgvuRDO28a
X-Received: by 2002:a05:6a21:468a:b0:3eb:3b69:77b1 with SMTP id
 adf61e73a8af0-41c5bdd1f68mr4760777637.46.1796867221338; Wed, 09 Dec 2026
 17:47:01 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207114433.2340643-1-caixinchen1@huawei.com>
 <20261207114433.2340643-5-caixinchen1@huawei.com> <CAHC9VhQR3gkf5H7hc2uG+nGHCvJVoDg1vQyv6G2SDx1_usAVdg@mail.gmail.com>
 <e00e996a-1372-44ec-849f-990f24a71727@huawei.com>
In-Reply-To: <e00e996a-1372-44ec-849f-990f24a71727@huawei.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 9 Dec 2026 20:46:49 -0500
X-Gm-Features: Aa3M54pimV-qnuzWW_jEPxJstX60aF5SK3PDvs2mpid57rKZCgYGvgicGfp1-BY
Message-ID: <CAHC9VhSa+eK1GVRsm=AdJd_UbJyWgmakSo-wOONyGJJ8BEgHXQ@mail.gmail.com>
Subject: Re: [PATCH v5 4/8] lsm: remove unused lockdown audit data
To: Cai Xinchen <caixinchen1@huawei.com>
Cc: nicolas.bouchinet@oss.cyber.gouv.fr, xiujianfeng@huawei.com, 
	jmorris@namei.org, serge@hallyn.com, shuah@kernel.org, kalevi@kolttonen.fi, 
	maguicai@kylinos.cn, linux-security-module@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, lujialin4@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 8:34=E2=80=AFPM Cai Xinchen <caixinchen1@huawei.com>=
 wrote:
>
> Take this via the LSM tree, thanks you.

Merged into lsm/dev, thanks!

> On 12/10/2026 4:19 AM, Paul Moore wrote:
> > On Mon, Dec 7, 2026 at 6:13=E2=80=AFAM Cai Xinchen <caixinchen1@huawei.=
com> wrote:
> >> Commit f5d0e5e9d72d ("selinux: remove the SELinux lockdown
> >> implementation") removed the only producer of LSM_AUDIT_DATA_LOCKDOWN.
> >> The type, the u.reason union member and the audit formatting case are =
now
> >> dead, so drop them.
> >>
> >> Reviewed-by: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
> >> Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
> >> ---
> >>   include/linux/lsm_audit.h | 2 --
> >>   security/lsm_audit.c      | 4 ----
> >>   2 files changed, 6 deletions(-)
> > This looks fine to me, and we can probably merge this regardless of
> > the other patches in the patchset, would you like me to take this via
> > the LSM tree now, or would you prefer to take it via the Lockdown
> > tree?
> >
> > Acked-by: Paul Moore <paul@paul-moore.com>

--=20
paul-moore.com
