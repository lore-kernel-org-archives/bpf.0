Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797717874;
	b=kaFTg8PXfivR02yhVVg+m3p0D/SCb8OSlkHjqtpqENMbJ4wLzLbo493Cw4QkVwoxtwe0
	 vmbOyyBCFjhKya/vtrMThDB9g5njwm2igJCJKWcw8ONHo757YiBRC3Qc5MPXw1wfnT7wi
	 4my3DyfsSMHOoeF/zOtsMqhrndMo1CF2+VLzAlxfZ/SU9ePxxm2T90aNzDrZXD5hBBkuz
	 VJoFs8nfN+H8XCA35DAIT0Jns9sBY0b0DyUgxgfiN175LVHNQUMD5V65GT/thly0NVMYd
	 MkcqJqgFb/itRIlH0UVJhHH9EI+f2foOMaEqhvmO6aKkF6GhdVmFTKtKAA4PZmt478g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=9pTOs1Ea41yY43i5HG2XJYlWe3uD4cBClYsiVvVFYVo=;
	b=3JXP7ef+bEtFjYT0igU5jNx2eZLrT7l2wZHVgq/CMOrm7DfZ/gU2IMymDj1zASIaTkC2
	 N3yhoes8QK4RL3Mb8viSZf+zeGKADCdEf6AchzeFlh6i9DErRpdbVR602kGmIU9mJG7gK
	 y+Y/7caw+1sC4P56gNpxOfD4Qku7CsakWqLvc9ChKGxOtV0uFkX6+W29waVmqwxAe/UqX
	 0ZLroPDY6QZLuWC5re188r+ryD/6p7jaX/hPfuOvJLpYcmPqFElViEieohu9czAh5IpLF
	 ZFe7gIrN3Xf2z+i64iatY02ct2Ab+QWiePVP+0n3+8qKTyXknKEpuY1CpqxgE5lgZgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Flnl0UPZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C4E5606A32F
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 22:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C4E5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Flnl0UPZ
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921d59aa5d2so20144176d6.0
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 14:04:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797717872; cv=none;
        d=google.com; s=arc-20260327;
        b=nRgef+4rOywBLJyI0ddx2hZv8Htlg/t444G/DLG/24KsLjrNLyIJtWzWoB+xjB15yL
         8h15ScturrUyYs9//cw6Nbl7iWmDM6aTrlc+UZyK+QOGrVPMgK6LlAX9jgbMIoQo3/f9
         O9Y4Esa3hsTkWgaY54jDt/4zAyvMtJrX39NsiT+kmPk+8H2STJ2KGHEo1wLXo6xsgq/v
         FJq+ySI8zVP1Y6ABt1jTQyEHMI0Pmh92++uKbWcRYlnbCcqDd2tRJE6eTP9r0mRfSZwt
         g5VbjnVoOG7E0lkZhTs00HUbovLsoshYjQIJb56Fx+n8zUQmGeuSuRMPb8FOkAoyDL3F
         65hQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9pTOs1Ea41yY43i5HG2XJYlWe3uD4cBClYsiVvVFYVo=;
        fh=GheExqJTH7N6zcLIqNH/G2Vw6y/RVk0i0QD0zEdvWA0=;
        b=Ug1BkjEjkxYU3oilKZGICGL+GO4Z8vDw625dG+LulzMDQIMh7wLUwbIosol1D6Bqsb
         Gkj1h7Vmm/jC7eWeyN5YK6/aWDOBvk0CTkWJ7BefW6oVmvQbSqB/GlUr0sHHobMGKwds
         TnASmmolE8e7Xx25OJ8AIkcLfoj8bpjGva1PIGEDTDaqeQM+iWI/ILpJj8pxbzY2Oi6G
         WPzHp49PZqaR1tO/fx1jSF2UwnS50HMZ8IhKrCvjk4U4OBlATG2yajLvV2IPp9vvyy3y
         qcdFID+bdeaTk8FaqRxwca1RZQBfq6zTQlbYbh80fDIAtn/DaCRSOoZhXlhHFsxGhDPX
         JgGA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797717872; x=1798322672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9pTOs1Ea41yY43i5HG2XJYlWe3uD4cBClYsiVvVFYVo=;
        b=Flnl0UPZW/+v5Y08ZlQnZ2bPP1txcg8HaSEsiPODDydyA2cFAd7a+xDHj1pDY1J20b
         me4LUSkAvPDJja07u63mX3VPKVTlhSSn3p+G6kzKOgtEu6nmlk5k1cem97cGJ9nekFN+
         ANaq06jcb+23K2a2nxhL93t/f6rmmG200XC/vnykMuf5G/EC0f+sidmFm4+GLQ9JGzV8
         n61ID/jYyMiE2mpXHQDptyNshPTfEfR0RjVmBkeVUF1AZ/FrIBIKE0jFhOyoibMyQ4KH
         uwMTUqgOijLqMNGDm9kmwMleMRFP2nQ8MX/QKEcCfU6kPjuh731RPh8yzGMdnnIY2yhc
         hrRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717872; x=1798322672;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9pTOs1Ea41yY43i5HG2XJYlWe3uD4cBClYsiVvVFYVo=;
        b=BlCqz5JDY10lGUMAaLq221VVkDzw1/1t7zg2W/ZZgxJiMxXTRXXNp4HN2SIhuLydOW
         MFdhTZmNJspz4L6lrS/aDQCksCfFIG0qGChBP9Y09Tgm68XTB9Qg1AA3mHGLuIK6r9UG
         bZ+4Hpdegqk/ZSAnYlCXS1V9pMxaGZrTHOf7fTqcrf62e1KYYMLL5sWz5T0cAxtUpRoF
         xso7Z+vMRMW36nOW9GQnpL4cPiCr+cT/DrYM0d5XtbSINoWyYIVTbYXygv+S7Vxzu8Ea
         0+JVDD4vuds4PgNXi9/O3pKSU0lAznYH3h8/XCKLNic37Q/b9Lf/DRqZQnKj2xGJAtfu
         Bwmg==
X-Gm-Message-State: AB4q+uGQuC2LVy2DONhb4JjMOJfIG04muwU+tDeI1XAiwMnlMQqauZxe
	YP9IvsgJdJNawqKLFtr8eW3hMEkX+5hHAqDoN4wBc+bGb5WFS2ozY4BVuH2Q3XCr9u2adBW70NI
	2XkzdLEmQBkdBC6y4zSYRG0F0Ld7Hkj8=
X-Gm-Gg: AZFdTZcXHg96Np4ZX/vREYUoDFRiiTwzpSlZLqJ6dMMOYRe4sOIsx6AeUJS0CbNh8P5
	pNmfNFvdiLIOiB/GNyP9dXy3vXc9++g52ZzFMF3ridMAkx0CvWbatHDkzmnIqC4jJe7Tkcs4xYQ
	mC1bWTkeIGqMBBYs0Fw38UALTnGLJ6uDTvmd1oyyPshkqRYR4ymBj9poPcUTkmDR/NfCiDmiXRj
	ch5aWD7eRK3t+oYXEnTpAdh/2FbjyL3DJ5HO+DxU7mL4knhB3J3b2SKOAfibwGNQonKyLt7cc26
	znT4K4YhRHreZVYXn4VID9GMaQJOVR47Q0SusH4ltczJJtCcuwgzwMzhac1Zw+w8IWepU2n9KRH
	mTI972XW2arbLfVE2rnKUAKlk3SBVFfq03BJWyU+JQYk4F0bMHpJt/8KuPkFBCMIVt36JptZC7V
	kdJ+0teXNMXAtq
X-Received: by 2002:a05:6214:3f86:b0:923:f861:400d with SMTP id
 6a1803df08f44-9246eb9d005mr50497506d6.28.1797717872545; Sat, 19 Dec 2026
 14:04:32 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
 <CAEXv5_hC9XTo-yA+EzHK0s4iq0mAsJERZu_fHOZG1=+9AxQ+8Q@mail.gmail.com> <DNOIMQQLDK1O.3O9OPKGYI6J6V@gmail.com>
In-Reply-To: <DNOIMQQLDK1O.3O9OPKGYI6J6V@gmail.com>
From: David Windsor <dwindsor@gmail.com>
Date: Sat, 19 Dec 2026 17:04:20 -0500
X-Gm-Features: Aa3M54oRiK6yZ8g_YhiwHmeI43fs3hT-Oz_F9Us6iBKuFdGw4u_rVceRC0jvUVQ
Message-ID: <CAEXv5_j3sGo-o834xiiKB_ammHi+792JBAiPsTZfpm1yB078VQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next 00/22] resolve_btfids: Untag fmod_ret targets
 that are unsafe to skip
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, a.s.protopopov@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 2:03=E2=80=AFAM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Tue, Dec 15, 2026 at 12:12 PM David Windsor <dwindsor@gmail.com> wrote=
:
> > Did some testing of this. Interesting case: ima_collect_measurement() i=
s now a
> > valid fmod_ret target, and if we attach there and return -ENOMEM, IMA s=
tops
> > measuring all files but still allows reads to succeed.
>
> That's expected. IMA allows the read after a real -ENOMEM too.
> When IMA enforces appraisal, process_measurement() returns -EACCES.
>
> > Do we care? If so, perhaps not allow anything in security/ to use
> > fmod_ret? Would be an easy way to not have to think about complicated
> > security decision stacking etc.
>
> I don't think so. security/ has bugs too. fmod_ret should be able to
> keep user space away from them.
> If a skip turns a deny into an allow, we can add that function to
> fmodret_deny.list, like aa_path_name().

make sense, thanks. This case wouldn't be deny->allow rather
measure->no-measure, which normally requires root to change that. This
could allow us to do it using just cap_bpf+cap_perfmon. I don't think
it actually matters, if nobody from ima cares. I just wasn't sure if
there were more corner cases like this. Will look later.
