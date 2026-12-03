Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796271800;
	b=JM1QWi9Jko1+8PD9bVPpQB5BuZiRG5zrQ02TCAuJJjp0m4E+D1/uVOYbI1EkGk2UYHVv
	 UiMdOwpzgRc9nJhTR/Co6RJSn1z4pmkTO1ATkoaQyR7sPXQWtIZJSV3hfTL+oTfJUZEnq
	 vgq2WHISRDD4KLwP8amvvwfAcep3mAluqinnLidDn8ZEDa/TbgJMemWab0X+ZNYEYEwFs
	 YRIEVnhQbKpFCnQSk3+t+gsdM/MOY0H1s7xjkWHTfnznSGxCDm/azrfP1GRHScUaMO9PN
	 DK4CrrE/sSg+tyL3D6izP/0+SpQlRRLryw8EWqjviQFS1KtH82g+96+Vk34ZgSCaNlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796271800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Subject:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UZdI7HvEWDnatG8N433YJ3zrmSGxNmZaCW2Ycb6niG4=;
	b=gMoTLSJcyIPLc2A4pDx0AgDLuM2a7frZeHG9LpUuEKmpRojP/ZItHnh2C14daHyz0vX2
	 4K0E19EGESNJcvJqT9FMb12qY4fqLt7n7fz/+Kd+Yceec+0baGAqq8VEli/qDeRLEGxG+
	 kzqi7svGyNoX+24daYGo5w4kVHeI/U3LQbsFaB1kbrTnw78TkyBe0wIJJs8gQVTgf+9S5
	 tWq1qkZ3MOysmFKLQAwGEecyrLOv58h2ZNniee8W79e1RBcvpe4UpO/QeHsclN140msRV
	 TK9MxPgKJURj+BWxa6ymcKvNSbXe5kd9XkCM0dvIJHqiftrRk02FpBQRg7jxKhEc/JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N2qzpb7U;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B95606A32F
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 04:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12B95606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N2qzpb7U
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so6999532b3a.2
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 20:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796271799; x=1796876599; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UZdI7HvEWDnatG8N433YJ3zrmSGxNmZaCW2Ycb6niG4=;
        b=N2qzpb7UyjVs/urSmZ+GmnwjgACHsHdhEFdFmmUxQSkzmMtrUveqJNtP+snF1g0x2U
         Azx/KC+uw3MkwjhoMVa1hau+X5RoKwMj67RfY9aFKwV6JooBMz6syve2E6C6L7i/CrIr
         dlmD4LkZrWD2sqEEH1P90t9WP1pTL2nJrZ1oOYfZKhvU0idZGX7k1lMdYTIAeyOdGIcC
         ViXj3ZhINLKLxYZkbaFEgHey5uN3w2i3x+TLm32dOXoLL9CPdTW7LEpJ/PyFCj4Kypwj
         GJ3zBMz3dGeQxbckl986Git/ErY5FlueY1ao4EM+eo++4oEQ6ZnovIcyxh3BZCXqmcXs
         ZK7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796271799; x=1796876599;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UZdI7HvEWDnatG8N433YJ3zrmSGxNmZaCW2Ycb6niG4=;
        b=Rm2weopTQClzlKvKcI8JWMP//jh4V8TCKD3GWH0mc2W/mlhbZm70QjPoJamQUaAV9I
         AGnM3NEl/eVWl545yTtKa7l89ng58i3/ImfYCfcoN8c4gmX8UHj/KO/L/KxfyHgieqGm
         E/aU6WZLWHr/Qn74HPDEwHWygUq0zcjHvw3SJt5oRsh2g36gWBvhzKyCjd6qd81rUryL
         73K1yoidEHoXIJX73OmwjFsTiOMstDTwgsmupsFHo3/FlsuABty05S6sqTBNLpARAIaM
         qMNajHkDnrG8vY2+ZKqkcEZlyqCghc5Q9Hs2xemt0MOByi512X3UfiLJAvb7q2D4OERU
         EfBA==
X-Forwarded-Encrypted: i=1; AL+hErE0xslySA31kCuLXKMUaQGQ3Fg7ZFdWY7GfKOvP5rWRgbL6hwidWAvmDB2XbFMnz0l6JGg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+khS+kvQD+Lja0sEquUYr2JkU6Yy3WFLhRWMWdoyoF7A7/cHuT
	sXinrxrZ0XdIZ05+k4LtRZncPXwafBOMqmpFVWn881goGNwME1shsDT/
X-Gm-Gg: AZFdTZfjLKtDISCXn2T9vGs8o/deTs4DeyVQGK63JOC9rHVKLI3QhZqxlVGGbnmvSy2
	6FezncaLs3lhxFZbr4n7MsEtbXuFURzG56j88efmAlSMcNkdsQeDKojJBtESVs9S07PkghmMwEO
	PSKRQHH4tZ3ULmgp3lYcK56Vh5lymEl6S++Jk9oUasQycBDltDTO+dhpIHlSLDXsX/3265GLk2c
	sgzM9dOEKa71N/wVQbQxTWISyA81v/Y8cTM7u1LOhrRFxy2QE6JV5NfHhyUZ7E6xOQjsAz/Y/NK
	MJBRQDUbnMX2XR9T///bVcDmKox44bxDJevGKzYMLWPshnmpWa0dgJ5mYAQZDpiGkQedwgCxj6v
	UsUtQpgR3P+FF/e/h1Xc+D14to3SXkZp09PNnXOvaH8B7PwL1tj0RwQvl+aEb2N3S3DQJ00HrCg
	06nZAImAJzrNcIExfxzZbWFywF9DqGifdANjA8Y6/YaM9kwT/2ej3eppNPVziTqqyqSM/mx5Bbt
	hLwKeZgWkw8psMwxLP6xTyyenKnOCS5oAOLWHcjGThJm7evMZNpZucUHyjm0k992uKu0Ls9wFt/
	rPMqi/rmZVebfiPAW0OSBbpKrcM3uEyE0cP0+MvV6Xkrh+LxmjGuOgAdlUjqqNlZ1pkbKmU9US8
	JTs77WzSOoaQyxkbb2wZ3OOwZ0x6gUsn1ARM=
X-Received: by 2002:a05:6a20:7348:b0:3de:94b:7e68 with SMTP id adf61e73a8af0-4014a379d3amr48254808637.8.1796271798972;
        Wed, 02 Dec 2026 20:23:18 -0800 (PST)
Received: from localhost ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc80d4sm23564389a12.6.2026.12.02.20.23.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 20:23:18 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 04:23:18 +0000
Message-Id: <DNAT7K662ZA2.2CXST8RW3TKIE@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ramin Moussavi" <ramin.moussavi@yacoub.de>, <bpf@vger.kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Dave Thaler"
 <dthaler1968@googlemail.com>
Subject: Re: [PATCH bpf-next 0/1] selftests/bpf: cover shift counts over all
 operand register pairs
In-Reply-To: <20261202221801.3863568-1-ramin.moussavi@yacoub.de>
References: <20261202221801.3863568-1-ramin.moussavi@yacoub.de>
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

On Wed, Dec 02, 2026 at 02:18 PM Ramin Moussavi <ramin.moussavi@yacoub.de> wrote:
> So either the 2023 definition is what a JIT owes, and four of the
> targets below are wrong, or "undefined" still holds and the sentence in
> the ISA document is the thing to fix.  The measurements are the same
> under both readings.

JITs have to mask. I don't think you're seriously suggesting
to "fix" RFC 9669 instead of JITs.

> A hundred pairs times three counts is still a small test.  The patch
> below adds the sweep.  jit_insns/shift_counts is already red on arm32,
> x86-32 and powerpc32 for part of the counts, so no green subtest turns
> red -- the cases the sweep adds are failures in the JITs, not in the
> test.  The probe used for the measurements is a single self-contained

More red cases in a red subtest don't fix a JIT.
BPF CI doesn't run 32-bit JITs. It doesn't see the new failures.

Pls send the fixes for the JITs if you care.

pw-bot: cr
