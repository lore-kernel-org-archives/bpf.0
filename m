Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024786;
	b=YufwWtIKVvXZKUy3gNdA15U+FFtX0e+RQI+rOZad1MCW0xyJVVCI3qvgLVsoioCHUxnz
	 P8Bq5zGq6NDi1gwntVf6hBF3OxusJGEx7Jbes6CjVaN+cJqrTGytu0TnQAHStaNoQV2uc
	 G1/V0bApZT6lVAQQeF6pEgkMmXDK2lT4dKXbWQr/zxQHvNIu+nGJzeKWzi+pM/OAQG4Dz
	 L6Kx31oJguip4VEko/DjvTldJqzMad34MNYEZfFSm3B+RYBQlAcns1Si7CC4S7/72PY6Z
	 CT/W9HkUjPaB/1+6G9EOYEVq1xjUHHy92Sr0hmMhwWLu6yMtWDE4B894xXE1t/XM07g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gTtmzRi+145HU7bY7Fy8B4tomoPNnqNltjzpfpjTkRg=;
	b=GXuskYLxYmCJpKB9jR2XJFS+qQkgsajtJFwf7wkAmJ88S0XIz0zLcD2wLWhs02yecrO7
	 0mEjC8+ro1zP16I/dK+r1uIVIBU0CbmSVpMEyzo8jBo/uN4r0B3RCcWsc5egJPmF7bZIV
	 0Q1TfUiBTL8zfzy977AttIPYMawzO9Ig56ZYnK+Cg9RdNwzR3h96WTgd2N8qPZg4dfdWs
	 FYmUpT6bcTwmE+TpV7OKlLagIPTGIxKr2Mb7SVJGAGrdr0uRiE2hq5IZi8CsWJYZm6izQ
	 klQ+8tWdInKcTWtB7Klq0q5+16CePeuttDOFwNR9gzJfEySDtDzc4aDj7zHg6t7suVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V0Axz33X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5F8606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 21:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B5F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V0Axz33X
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1126737f8f.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 13:33:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797024785; cv=none;
        d=google.com; s=arc-20260327;
        b=HCGir+XAKTtGX0KpDdAj4vGmuuyrErizqP7Ishk8c9H+iScuG2ioH9eRj6dm0zyJF2
         Lw/kD0sfOWlPzV4hRYF7uKBd4seil2jbbP95Zf2vtgo8vZz/nc6Gnd6Xg26jr4/qnj5y
         aBvIFcAKnozVZ64Ku77zJD7PZEWn9buc/qHf/h81EDP9WFJv/J5Wcn1SKZn850rDH8AN
         cKJky1E+nD/ZfTovo34jzdq5mUkBjx7s3LzjfmxSsi639brKn3fjVM6CKu3z8sR24mp1
         C+RLCfVyEGkFyzJnuJCHs6dZTq4DbkJSV3eA4Xjm5taUNUW71nhPF6y91LT3Ujtem1mb
         1VrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gTtmzRi+145HU7bY7Fy8B4tomoPNnqNltjzpfpjTkRg=;
        fh=oNiFMTaH04NSprbpyEQ2yI6tK7dITrtnmYdK5kl1/6g=;
        b=S6/j/9l9arHK6JskxV6tOd1aK1p1EjhpxYlusA5F+RTXpvslj8kJu2LGoD+Qcg5fJb
         3LYevtiqFQNMUS4oEsoaoSkYSieZB89W/CksgeZJ2NJ9vPiASlh1OlZeZvnkaPbkMbby
         5F6l1v4aDMMhv8kigjoeO0Ys5W6IdAeu3WnEvhaHgVZsySfwNSUP39V2anit2fvyYbUx
         3/r6SgPb4PaUkgkyYAilSyBPx7FW1xRkiBMo1smSjC8vaWgUb0JC8yEKxaSdjQweF0CJ
         Fv66XN++MZP7qbiz4y8zJOjTdEVx3T+dUWS1VbM088HgCA5qPv4sEXOLuGKpP12UtM1Z
         OlUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797024785; x=1797629585; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gTtmzRi+145HU7bY7Fy8B4tomoPNnqNltjzpfpjTkRg=;
        b=V0Axz33XsxfkmeGG8kK1Q/GxZl83yf280ZtDtTokeNazaOT2TIJ/ZzhFffFY7GOgBi
         KULmL44TOkY0Nb5AHgzjnBYR79QEt1HCauwvYDVVHEMNW5FJUfCzZdz9gS+DrltiPLQv
         3JAz6jFe/01IL26A9Gachhw2WDfQlKjs4vvj/GXUC9ONwamfy8Bp00Gl2/0wv/Liqp4z
         PpX2RrWjgLHNcvGF75Op6QpSKIF1Md/2paDnOPlq78baxg28lMe9RhJMvjOA++vOIvjf
         aJ7w9bUCUN4U5ntx9Revu8iUjxmj2T4FUPFkj/zy5nNAcrwdxWlLJW+dmfc/OXEbI9No
         3nbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797024785; x=1797629585;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gTtmzRi+145HU7bY7Fy8B4tomoPNnqNltjzpfpjTkRg=;
        b=MCgPs72F+bSVItnOSDJ0WGVWq5vOVfP59bKlqSUrEMAaCwKSh3KuaI9LALluC94g9G
         BBmxW9dU2tkMYCLEBGrhEKTCIP5BbMEkF/CKJ9Fn8gJuHqMrBEL0ApCfwdJFw4pAjpZY
         Z+ag6+BkFuO7Mscgbs8BT6e7Rd8Txy4a2OZoS97dUqEYUl8N+1g9VNhFvq0LOAxiOHem
         YSyuMKvAUsbtis1wgha1WyC8v1MdftgiY7NmEOiu0lwN4I6PMQ835tAP4pC1kMGakjf+
         st2aLuCr9Q5REYtqJUU8ozukoUVgxrf7nToqUWcSGNtW9S3GArQNsUKyfZhcVn0CyaaT
         FdcA==
X-Forwarded-Encrypted: i=1; AL+hErF04JBhlUU2GA7ZYLI9S9tiVPGtD/DxMjFFPMuvYdgcDRPbFNCVvIK2/vlETWQCs+jOYeM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2lyS4Cv8TxxGsYd5Q1BZaGiIV1XLLhNAzpVOimY64moMq9HXI
	sx0e9ae/ctw1k1nhi2TYtoo+AswokNwudT5Vc4mpdWE8Be4ASATUBeYuDY2OkS0aFJxT/SukaTi
	ifqq10nWD02m7/PEyErqQUayXKfgWpA7bqRxZIu4v
X-Gm-Gg: AZFdTZd478siNijvYiVdwbdQLrAJUNp/ldXkphRL3FFiQj3FzXNG/fwRHYYknRfJpou
	QR1raeD88ChMLTDJdRBCRmGv30ez3HVtBs26NXU179gwsPL2VmErS3MIdx4ouKItAnsnXM9FF2+
	OyosXjpQ50hv3EUpzsmjAXNPYYuKvax7tBcKe3C9z14/caBaKBWe8g3x0/kqf145Nx2Hu0TdChb
	xzX/wbnOz/80JLESfv72aXty+X4PKNK6QuM4d6M/DJyxCvzeYLh6cdQsMhJ96r2gPtz0swSBwCP
	kYkJKypkxfxFabRXmm29dg1hT+TbXpLgVdN0khEjbOwNBsagv0Sc3bEkTSm7eKTen83g5aQrThM
	hZGHSAqk+QmZsjPJbVGbeIj6rqKe2hgUz2lYvzcSgSVjEozRMLKXj2rKdevM=
X-Received: by 2002:a05:6000:4a16:b0:4c6:e973:cf27 with SMTP id
 ffacd0b85a97d-4e33e9768a8mr6894033f8f.35.1797024784184; Fri, 11 Dec 2026
 13:33:04 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com> <DNGS5BHFVOCI.3MUJ9QDFC4NVE@gmail.com>
 <CANgfPd85VR3FzhhVPk37C0bo7LKysLOCNMU4sO6DHBBzisGKNg@mail.gmail.com> <DNI70OZ3KVNY.3POOM468KFCKI@gmail.com>
In-Reply-To: <DNI70OZ3KVNY.3POOM468KFCKI@gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Fri, 11 Dec 2026 13:32:53 -0800
X-Gm-Features: Aa3M54o2Thpo1Uz6vJAK1jdV1kd_KiNxuBGBg8-X7dvNGamZuD7jQL-XXd1qLao
Message-ID: <CANgfPd_tK9B612LuPzASVa4EobadbAgRTW=9dUkOH7hpxUHLeA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v5 00/13] mm: BPF OOM
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: chris@chrisdown.name, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, JP Kobryn <jp.kobryn@linux.dev>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 12:41=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Fri, Dec 11, 2026 at 11:31 AM Ben Gardon <bgardon@google.com> wrote:
> > Is ManagedOOMPreference the primary usecase you care about? I ask
> > because I want to understand how you envision this being used, given
> > that the policy in this series is invoked reactively in response to a
> > kernel OOM versus in response to PSI or some other system. (Though
> > such triggers could certainly be added in a subsequent series.)
>
> It was an example.
> What I sense between the lines in your response that you want to land
> infrastructure first and truly useful bpf_oom is a follow up ?
> I think we need both from the day one.
> Production worthy bpf_oom will give high confidence that kernel side
> struct-ops are solid.
> I want that bpf_oom to continue being developed in the tree
> after it lands.

I was mostly trying to break things up to make them more reviewable,
but your desire for it to be actually useful from the get-go is very
understandable.
I'll remerge the series. It'll wind up being quite long, but certainly
more useful.

>
> > I'm somewhat inclined to only handle the ManagedOOMPreference
> > initially, and add the pgscan_delta stuff in a later commit running
> > proactively off PSI hooks or a timer. WDYT?
>
> I don't quite get why you want to push pgscan_delta to later.
> It doesn't sound complicated reading your discussion with Chris...

Probably it will just be a separate patch.

> But I'm ok with delaying it, but, again, bpf_oom needs to production
> worthy. Something you're proud of. Something you would recommend
> people run in production. Maybe for one specific case,
> but it needs to be real and thought through.
>
> > I'm nervous to take on the potential maintenance / compatibility
> > overhead of claiming parity with or, similarity to, systemd oomd.  Is
> > that valuable or would calling this just managed_oom_preference_policy
> > be adequate initially?
>
> Similarity is valuable imo. People already know how systemd-oomd picks
> a victim. No need to promise parity.

Ack. I did like the ability for folks to use existing configs.

>
