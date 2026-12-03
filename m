Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261082;
	b=mzAhSw8gY943eBhgccof7yG/vvzov2/VfJIUNfVMCu8DSxIKgJQl3IYhZ7mU+2cWn5Cu
	 vIQxRXFfdRg9OqOJQ4OsvykD8xytU5Pt00U5h/hsgz6KMD7sPA5oU95LtHgNypngt8AwK
	 zpPQY03f7hiOQAzPJ3oO026QzO7lF5fGyZHDujSXC/66RxmO8p8kzYJ/A4G9p8vztzdJQ
	 GuSzLVqsu5ODbFM9OdzUicrY6uViU6CDKzlwbh84HzlwD1tgrmTd4QB5mrJR8aT1VUoTW
	 YHvMIrq7sRPdXf5s+opmRLvWQAARQuGxCb+W4FL+g2rtq85JM0u21RfItjTjeu5KO2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=5HSfSvLa//CfBVH0hhFHTxv3wB6wVs82gac0sHka624=;
	b=Rs9ZV9d68oDd8Rb7WS5Akvj1LShH3NK2NJdkVQyurLxTFry/lITNPu9t2aie1C7tl4MD
	 Ue8pb7qPOK4WtJGXe3XpN9AqSUXp4pcxj81NCU4I0nUXIzNYLhsQbIPinwcZq1qJnlsj7
	 8ljZ/IweXVLy4GQ1zbWZwUN6vaCc3uDV9PEdb2Lm0jyXbOtl3sBCeYLW963s/PD5prQak
	 DUEjNkYdLyyqDP7CueVIfcav9D8vOk4Bh6ZAnfwG3DShWxuAADWAVFDvSVAfIJzIukERo
	 MTy/tCANZApkyo6m0slZ/rlfU0335essgdD0DY8jU1fuoMy6ZZOxErU0v8ETN0F/njw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9cDMDr6;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9050B606A32F
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 01:24:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9050B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9cDMDr6
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0464dd6b6so84435285ad.1
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 17:24:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261081; x=1796865881; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5HSfSvLa//CfBVH0hhFHTxv3wB6wVs82gac0sHka624=;
        b=O9cDMDr64agV5hS0K3tXmAYyPHvogSSN2Xqsz/2oD4T0WPqGo9i3lARwYbWhmvw31s
         GUgS390k1oBM3VURY+aS2sOWC65rfru92x7BcKQYbmu68QqDvP57806DLh3HNjIgsFot
         JVFyn10BvFlpjJQZvTKuU4C9tPbfeZlZjS4NzaVBdC2jmQBhAcgu1ykJ6Du/at1epk28
         G4PIOBf89QSpyhV1JaY/FCKapd+lwqfmccMU6YlJm7qnQlJnoPESAPwSHJNDG5N6I/gS
         qQOGmzQJ+xs0HInnsX1dTjmCxOwn8v+7C0Rz+6UYcs+rS1Ur9jywHJZf57AMN1y/PBIK
         XxBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261081; x=1796865881;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5HSfSvLa//CfBVH0hhFHTxv3wB6wVs82gac0sHka624=;
        b=sj99Y1WS4ZGafCEJqsDE/NP2Zg+SXGKx2tkb0XgUYvmubBv6y4UOgjLFlo6wAEE7T0
         fQdNq2xcuoFClx3C7j19d2iIwxqNvNcOqcfVvC0W6Zcyt7fDmpDgh7POOK5hivq522D2
         Dss10uHOjKDSSZ+NgZTPZ+acOu0pncErWutScu9tr6X6jLXxRhdMtSVcEzZqxcgHzoQi
         NZf/aPbONQle39ZNTHE/w2uzxztmwtatiwYco+UndotCuD1V7Qq17TQRl1Tl+xEv7bcj
         Xo4fLdTTNgAm6tupRUImZpJIuFFYGXut0nHXTnDxBnoT0PegB0Y38PCQvdLn8poeJ9G/
         vIjg==
X-Forwarded-Encrypted: i=1; AL+hErFw//6uqyHdPclhinlVDi5sOaxlXdV/xwviN+Vy8Zz60cIZSCWiJh4vEVvBQkrCdJezdI8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pTAOiMmRh9o+pk4LqFni6Ql+6uI18G5SKjCukvNp91MnwMOxz
	HkmzoA96zpFewr4fhchX931Gy3OWBY6UJixctfPMwhXLu2LEk50hs9wf
X-Gm-Gg: AZFdTZejojWbJnrgo75+Necr5LlqHVIG1W9eqyPh4EoSg/0xNZdx8A6afZ36TmHBKO9
	hAg69vn+COhoualkIj+mSfcJk5KboQSkHUI1xsWK44JjfMhEc1UpC3mQIG1D8G/zTqHImeKO6cC
	YBH+VUFHYYk8ggYwsgs2p5tb1APmaeKIdohPKHMPDUi7nKtCuLZ5VivzfJnyfMpd6sGBK/km7A6
	C1tiyT5Ugc6XvHF7bCX1OV3/ZpGvy3v1s/1DJwxqIiI7rqpWQ7w1KJjXy1MZfvOiTCoJenm00tc
	YowS8B0+6YeDdyDwwpmUK/2TkMauapELDp/AZYGw0d6jHuzhss2rqdztAjKwa+3uxF88aPr1Ldu
	2sfA1e00Svwcl/1n3bGF12M7yY4rJRK+BLCYnhb19A5eKpe5XO7PXmW1G0qsQuHeLOaGPCIgIpk
	Myy5UmtiIv+MfrGNwBU5flYZS9f+KP5CRXOr4U/Y4c3Yr+qMl3YgBYcXu4l0jIoxFa1cUL3OR0R
	vQFJMf7lcsU/nfeuQ/VLVyswHuZoMRvm5b8L1dY0EjJinqKTF3Dpf4FGgktukAsStpXxsZyDw64
	Ra6yGwdKiTcBgZzyEwzixEnyR0xhc2vQIuE0zZvRHHBRvFGTWKCZyGJGB0qRwmL+a+fXzHNU2fZ
	cI4xey/z1qNwnhlq4je8rbuCFBogmP6WlsQ==
X-Received: by 2002:a17:903:2307:b0:2f1:9012:79fb with SMTP id d9443c01a7336-2f190127b52mr14859775ad.7.1796261080588;
        Wed, 02 Dec 2026 17:24:40 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f18c0cc955sm9152925ad.29.2026.12.02.17.24.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:24:40 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:24:39 +0000
Message-Id: <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou"
 <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>,
 <benbwgardon@gmail.com>, <bpf@vger.kernel.org>, <linux-mm@kvack.org>,
 <cgroups@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ben Gardon" <bgardon@google.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner"
 <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Roman Gushchin" <roman.gushchin@linux.dev>,
 "Tejun Heo" <tj@kernel.org>
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
References: <20261202210415.517651-1-bgardon@google.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 01:03 PM Ben Gardon <bgardon@google.com> wrote:
> - Patch 11: A systemd-oomd style BPF OOM policy example and selftest.

In v3 we agreed on a production ready policy that users can enable
without clang and kernel sources. Roman agreed in for v4:
https://lore.kernel.org/bpf/87zf5x1tqx.fsf@linux.dev/
but this v4 still doesn't have it.

On bpf infra side we added support for struct-ops in lskel.
So there are no blockers to have builtin bpf_oom policy in vmlinux binary
that just works out of the box.
The user should be able to load a different one, of course. Ideally signed bpf.

pw-bot: cr
