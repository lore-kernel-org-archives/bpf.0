Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934632;
	b=ePOR9VjASca8YKwi9UwsPmj8YX3Ah+74h3F9jhOYqso6+w80+P71uIDsnw+7jRZBV89p
	 R/is0IFTybfmtZho/t9Vwt2u3mrdmY2waas/lmDfeAJNyPMyC2UXStnnha0ITbo87uY9I
	 R5WNVQbNyzoN0+0bC4QeViuCSYWTgjexd+AqwnTQId15LlrHJA7brYZQaWBaqYihT9jR4
	 A42cU0DTtKA1oXV9FtMrjnso7FD2Dpu6/rUP7zzXpkyCRfO7Pj93Y7jazJ2MlEZHoGprD
	 nXg0kHyDlqPNQF0Lj//RWJSKnHZWMw188GNMueq+WNZd0+78FIcurR96xDYK1WeYoyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=1sINTYNHj2HjTn6vaKrHwRL0G3uoiccJaN5CB8UwbvQ=;
	b=L7NSjnI6Lvj02z/lVad/WYiagGj6BziLWTXTwKlKtipsrFpCSRD6guUy17yOaoiG9zFS
	 px2p0oWXLuDMT1FHNRLAzLZSDgFW9GdOJM5E9VD7N1jqiwDRXlaKWLv3sVJHrkcFsD0WO
	 eeZ5srLFKhy2mtiJfVgfqDBaX+vN9PNQ/OEDihmbp7S6ja2QXy16DwyTdC6fDVPLHFsDg
	 Jv3YsxFFdHoFvXJE3Rlh4id5QT7zdYyJdrS5IxSaIP1xIJTzlPR/qCPwfjL9EK58AnmB/
	 9HxZ+mRSPxRMKJDy8GViLLNJYhMOOvAA3Me9KnXOAtC7uLu/FgDP+BwenL6b+6Uj2MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bA1YhLQC;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B915606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B915606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bA1YhLQC
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f03b2e8479so59208e0c.3
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796934631; x=1797539431; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1sINTYNHj2HjTn6vaKrHwRL0G3uoiccJaN5CB8UwbvQ=;
        b=bA1YhLQCdLtbWRXmY5w76D9eaEd0T+9gZmiQ7pzCczkqNEcoaNZnt4Xg9/050yLKE/
         J8tDdfVmLDZymO5fHUBXPZ+dDatJ8uHKqMSvacRLtjelogfMywEEI9M3khWeur+PmaZW
         TRF4qay9ZPx2hc5xdQSUz4oeuX538BiVNy47gXzqndkeDCqik+FUi+yNVJYo46bqjiz+
         ATHAy1Ko5hXOuWyroj0vaTlCu2s2DkspQAWS8tXllYKJBvDEqda+D24lIHFYg1Am+v+q
         VpIwkK0g+2CDJhkV9Kwr0ss3NpAkD2eOFZardAisDhSNDhUjVsUsZZ3CCOg4OHjBNQLQ
         h7nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934631; x=1797539431;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1sINTYNHj2HjTn6vaKrHwRL0G3uoiccJaN5CB8UwbvQ=;
        b=G/dVpChfvhxA70HQYec9WJ0oircm6RAoa2/yXnCAkJ/ycUMy3l/89ie0Ob4OK3ZTJR
         PbsMNHOkUv2U0kKQaUDhiQXY7lkHqsInvNLacR4ceSpk3X3gZwnUGuB3wFq9se/GGdoO
         8BO2ajXyHVe3lbYuqstViMxN035hfPoSLoYO7MTupnGnXHcSatZIWB7kfV3vA18EbAYd
         xRlf9ZQ8OdkwgqAJAjB5IImYd6Rh0QajNw/bosQbcWWEPsmzLPEyXycpJGHZmWOfCbAz
         nYGf3+qs+N7hCPbi8SlZrOuYo3PJsuIkLhwW5NEAJluBQ2SuTBuAIH7b24l5ks6DaZ0J
         J6BA==
X-Forwarded-Encrypted: i=1; AL+hErGOWSnd1eH5COw2pdn5ybznkCepievQS+XGBLSzazadBV8R78X2fRew/DYXsF85V6n2I7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLsJp3IQGd9p+5EMOdz3FjRCVYRoZoM/Ka9i5rN0zUBYoP81uj
	/2V4PH0/VFjaPri5Tf8IP3UwoYKgBwpcAFi1pV+8miUWBLvgQ9rioGOi
X-Gm-Gg: AZFdTZfZLhm3HeDy2AdvtAR3CR4f7T7MubEeDnyqlOR49xIO9uOg546nmC3GffPkpY6
	QAxWvc8DIm3FM8Ak+BFTzKrakK1SWAX6Q2dFzKc+JHDwgrnBWnAwa/o5JkpcEhNjS07KNEWb1yO
	ObRQOb7eg59iC+vxtTjht70P99geVASg2hSfP2Fll3LVyYTrJhsWgcmh1lza9wBWwBYbLpJ97DJ
	X/mdttHc31qwv4NNXs9NFFchGDoQxdQij72VS6nUxC2I9Owpm7/TtsIYBQWsY51z1CiRT8+WFoD
	K5WEooD7OoF0WHSkMW8EaIMDfdM76Df9FBqgbXJ3KMUMjo1ozP+Ke/mj01KVFU3RzwjnqisQ2o/
	TIf7XZpKLgs/d/k9A9jIZcWlYrehf6GILyBahk58WiTu5KEXZBsOVKvKGHFyIeMgMyQoJiqAA7X
	dfdvZVQUBfBiJEwBzx+bc7Of4aPNB6f0RWqD/xXYifCviqnWjIF9RgfgZ58Jl9n+pbQOvvOnwI7
	nX88NXvxU6zumZ7p3sfYCYr6OhMAn25YC7ekO2yt6sKCcmPz6rQXM+lYNEtWVDazdW7g713IYDu
	COIAsuLruyASBWfwa1lDQqj8fITlnI88SPhIjyIn48UhraKKacTWFkUgj2u9SMUyKv07vV866xe
	1o4ypbzFs0HdZCScWRpxE2EYmEcAnOgMwKJudidYpzsBiz74sSAD2Bu+K
X-Received: by 2002:a05:6122:8f8d:b0:5ea:e324:7c0c with SMTP id 71dfb90a1353d-5f0676b1b68mr474256e0c.22.1796934631080;
        Thu, 10 Dec 2026 12:30:31 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f067a779f1sm208258e0c.9.2026.12.10.12.30.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:30:30 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 12:30:28 -0800
Message-Id: <DNHC5WAETWU6.12V5VCIQS3D1R@gmail.com>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <martin.lau@linux.dev>, <song@kernel.org>,
 <yonghong.song@linux.dev>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>
Subject: Re: [PATCH bpf-next] bpftool: Only use -Wformat-signedness if the
 compiler supports it
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: =?utf-8?q?Mehmet_R=C4=B1fat_=C3=96zkal?= <mehmetozkal12@gmail.com>,
 <qmo@kernel.org>, <bpf@vger.kernel.org>
In-Reply-To: <20261210201523.335259-1-mehmetozkal12@gmail.com>
References: <20261210201523.335259-1-mehmetozkal12@gmail.com>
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

On Thu, Dec 10, 2026 at 11:15 PM Mehmet Rıfat Özkal <mehmetozkal12@gmail.com> wrote:
> Commit 8d86767be9c9 ("bpftool: Add -Wformat-signedness flag to detect
> format errors") adds -Wformat-signedness to bpftool's CFLAGS. clang only
> knows this flag since version 19; older clang prints "unknown warning
> option '-Wformat-signedness'" for every file it compiles, 30 times for a
> full bpftool build with clang 18.

It's a harmless warning. bpftool doesn't use -Werror. Nothing is broken.
Upgrade clang

and do NOT send patches for clang < 19

pw-bot: cr
