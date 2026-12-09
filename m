Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796851654;
	b=YQ0RnZPKPj5mhOnSSRLQYZRHU3gTnpNSFIxwR2E4/v3valzXLMxKP8m35IkbqVVgF6+L
	 GnLpIkH3mv/a77r1yzxBeH1umMUvye1tgTybFxLRIGbXLQPRzi3XDtyz4fI2Jc3ApbKM6
	 KjrBLe1Zvtg2+IRNQGNyVVM/pdeUfgYPxtE/zPbaY9+qHNX5C+8y1Sq5VtPb44MdVRDBO
	 yOzv3ptsLQtxmu8HniiJU6xl3b5P8/kO4dC1asUJxeu9Y2sYXQaJ5a3RP17veKQOmtT2w
	 SgXXf1awfCe6FcZkMWPjbOvqo+a5KAaFkqhef06g5A3RiKctHMsgEsav8BbbQD0tvEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
	b=A+s0VBj9XT2MnDDMnOtX8J95Na1dxNZtai05TgURJf8PPj6xLKKFnyNmRGHv82tgwKqv
	 krsrezNxMWESISm4p3GWwG61FnVkNyTR/2hplMP24R51lvFLa+poyfCTtf8n3U2+2FSAe
	 lcwjJbENVNMFaIXMfetC1hqk+bTmoW1P40dGVi4vWrm1O5T/xkkaa5qCltiOcAGRD0LXW
	 3sRdQCyVbBio165D7mXin6pOcn3qA+ntfsGflqUJ1VF32zlHrXu3rSF6mt+mSkEn+v6Jl
	 AF2H/9hG3T+lh5N2uCyI6dR+XewQZJ7CgeyJgzMrgasN3lnCTMG2OfXWqkk+/0mlkRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awo68d23;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EFB606A32E
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 21:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3EFB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awo68d23
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5545be0390so207178266b.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 13:27:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796851652; cv=none;
        d=google.com; s=arc-20260327;
        b=bhUY10g63QyAdeVRinUtcj0RV1h5SRYqCGXfpwcaAH3BNs5G9LymJQpFaYXp8TIqWW
         SdcBWv/6xXfuQLKNqC/+VUGvEaqjxAOwa7lJvoDFH7zDLYxfGFZn4OOUMbIahOSL1ISm
         zpNl4L0xk1X12MixIzE7LHXOsS2s0otk1eizpTEFN8okrPFB133izhvgRKyr/9B9zf4q
         S+2Pt4EYDrGVnue+oboDVjnyyNWs9vhj7uk5BHrHmReIhWQJIfNFTHDXSWVqBS2XdeSw
         soTuvcKViGS20L/OLho7WDOKwNiImWVDwsj1X4L4iI5u6jA54HbnPza6MYBfz548+EcQ
         DeBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        fh=xasvUpqZ8wjskMdilM1L77mPzLOE/QQ7EaLASfX4VN8=;
        b=BWd2wOepv3qsN+Koy4/AM/wzlDHMNSrxBJlrhWOQkYMv/DcStn/8J/M6k4jlD9SPTR
         bewENb+ZDPCKpyD8OyOQSrStB6VzcWxCZA+wK+cLh+iuGXqv13W5FO0SXvxewTae07Ms
         YIAABU0FofwnnOfs2OXjDb2BkDEpkEIFLxdL9cfGExBXoN7v5pu78Sb0FvZ91qrmHD41
         ikIRkpsRtLyo5uH+IgisEnOO8Md8IUzW8qeAK6Ve5QpwQEZb+tRSAjNE+qLLf4ouT+T7
         B4bFEdzd6Gw9PFLF9moaSdSBpsB0sqAExVmHN4OViF/c2YYxdUIV0uNzWtCcNJFDJgwx
         xnrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796851652; x=1797456452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=awo68d23DioApyIzeQQKANPAroLQbXfinc0z9Ws5mpQw6aZCYHcaurRu/x37LNRdIz
         0/+ydaRR0amLzgs3c0fe8AT3sp10+1nXTqotbh3Z1GBmVJpcqHCnQkkRHN1uxNflbkUy
         HJGejxYH6C5PB/KuNcRygFXLGCxWF7U2LopQM8VirGOua4yW3H0YPdRsDc9kX920pe7T
         +/VyjCT0JBFJlc0Lh26MS89kYaeljlCJZP0nRERtfb3ddd/gdgETrDRfVLFPyyYOpxdv
         lmaYWYyhLN7Lsr6pEQyKWG8zhvQxY7qFw40hdZJItXYZ+YEX3rtNjo1cqHjjkbUJW85t
         VD2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851652; x=1797456452;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=2CPS1lPVEky+jF2CUYispE88FAZ+RFTpKGCuFlTdcGWNEMZpr0v3BcFIptwwIxh3/e
         bNfFj+rJtzHGO9hYLv57XfAUINC5/jd8k1jpmtNsvkl8MvT1vegqyCvEMsorfqfH1qVn
         R/wyXoslLcO7aSy2/4zie4BEhaApIDBbN1O3XjSx/0uk/o5DV7d6G04VTuUjJ8K84iml
         Y9D+L+dREbn1qCHX7chPwRlqpLxqu29TIQWH0uzyRLJ9uw8wgRHaYiRHCI4SK4Ffal7l
         i6BtXeKEl5r0XxK5GBWMkJ4A1G/LRGGJnv2w+EzIwxkx52Xxd76jL2Lt2fS2zrfJJ9No
         LfHQ==
X-Forwarded-Encrypted: i=1; AL+hErEFDXozAsE1Juft1Hqed7asj0iYDW+tfm9kSZe/hvHXarKJodGovIPe/bepmPFKNRN99l0=@vger.kernel.org
X-Gm-Message-State: APuU4Z91F9NGORfY9w271+S/PnwMm3x6nh/SnM/8Nv/OIxeJHbDVDa08
	akxvQx0UbjbibW3jjZPwG90iR/KDsN/p6KcfYlzjiPTXN8nEWsih1Zrt8fB4aKn4pT9WFe7RAwI
	N/B9aysUIOdsOZuEszG/F3rAiotQqYkhxDTdnxc/U
X-Gm-Gg: AZFdTZdpQpd59ICIrNayG67H3Kq1c95ZCzOyVCOF1dlcLJTOigNB3I8OKlPJOMCfl48
	kvMvJf3JQC6eZ2wCNAatOgF6/qaL+boQWQ1Sb13/MSoGrM5zGFtenYz1e+iNO5EmlSitUtdkzJq
	SgRO9XTMj8X+i/zLe1Zgnynehhedg6igt4/bKH3K6Of9pYzb/L/G1yfkFrU5nwVHxcJ4dlWyPOS
	hLAmuOEjbkJa8BMwEEyH8KG08Ol36wDpBbV3oMgY9MZw3p9T9VDhjZQuooDkP66MNemCzhbUd0c
	6G5XKGvUvboKOeS+D+FujZvTEzpDLRzeUBvbNQpYKb3nhTo9sAvHQsFqujmWS9rxajJx5pVQNRz
	2vjfOO6XCcRkK+9SKoc8lwIESGgpht/f/J9qigSFRp2UqVek3t2WbK25iJZAqoigA0tA56qDGKN
	nqHKR8wkxeELp75wOdW/EeUNXFAR7zNi7m/LzX/A6eQdfB3tqnh7+7AuYjbQsm6HP3UtmHWBijV
	ztZqrCkxN+SVjwt7Hd7SG/b6mOqyIGW5wDSVeebqxQNWmmFriwN
X-Received: by 2002:a17:906:ee8a:b0:c50:95a4:d2d9 with SMTP id
 a640c23a62f3a-c5596706b9bmr321341666b.49.1796851651546; Wed, 09 Dec 2026
 13:27:31 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com>
 <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
 <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com> <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
In-Reply-To: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 16:26:54 -0500
X-Gm-Features: Aa3M54qiLkTTC_9kb1WwB_oOUDxHOLXcV6ADhg42TOZY_4Qzc67bGggvyeKPowo
Message-ID: <CADrL8HXs11TPmjPMoACAgwJ4x=3fFQF6fxJ7ZZJH5+Hke2jLXg@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bot+bpf-ci@kernel.org, akpm@linux-foundation.org, viro@zeniv.linux.org.uk, 
	arnd@arndb.de, seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, 
	axboe@kernel.dk, chleroy@kernel.org, david.laight.linux@gmail.com, 
	david@kernel.org, chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, kpsingh@kernel.org, 
	matt@bobrowski.net, peterz@infradead.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:52=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> w=
rote:
> > Thanks, yeah this is a good catch. I'm not sure if changing the return
> > value in this edge case is a genuine problem, but I'll add `size =3D=3D=
 0`
> > checks (two of them) in v4 anyway, unless someone tells me not to.
>
> Pls stop acting over every bot comment :(
> -EFAULT is fine.

Okay, I'll keep it as it was, thanks Alexei. I figured this Sashiko
feedback was pretty unimportant, heh... I'll try not to be overly
accepting of its suggestions.
