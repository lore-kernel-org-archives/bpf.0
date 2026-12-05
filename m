Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796455355;
	b=FFvSki8XvsSautAQGFJSdeI5aBowYMwv/ENyOGoxoTgpuCKWo9B75M/wt9prMnN9EVZ1
	 UziHrjsPv4vOmS4jhuRondhQUploCpDOuKqP5IUh/zQqixgaCUyleaCiTJumqYhRzNG6W
	 K0983m/8r7fbqDlSqQwFpCQg3nmgVBQhTXGuCllFFmfdJtDuaoMca5NY1CsXqKyDq8Epv
	 5ATQP+qDMtlbux/AZ0KZIsRy56zILUlX6mAYig7OPzY6j35GaE50t5crFCcak+O4/Rxtz
	 8natK8j6dFwrYnFIqFVPas3YNdp6VV2f08rIbZlaHKnwxfFoy7ayTkDJhaGYUD6LwmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=aFki/Xs8zc6pjZD8EvDsWIugsdacPqGS/7sb42N44sY=;
	b=aWuXecxUZyTZ9mAnK7d3vqLdv5qmT5mSfB1xiGYL6M83BE5huoUNlUOmxFzNazNu5Wj9
	 vOxUxGpSJ6SeapSff7ltXEvnH6rVHOBvRZpjW3dEg31K6Mi8BRzWrjr5Q2EzG9kDLwCFx
	 K9/mGMmcrIs3jAcFZesmmbR+WKrV6oHqmiJY6CgxJlf3pp04Rj77n2wheT8pvAfj5JUDW
	 VD0WlwnADAlomHGA/xD7MiL1v4LhhfCOj7pLzrLfkFbho7RqRFb4D7vyx91NNoVFie5yQ
	 Tgbrj7kq72SC8Z7/rEVpHtH1Mv9is/w78P8Ro3NA47Cmu+Kf1oj8FksxB6P/wnWFtDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNEj0tzz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F89C606A330
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 07:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F89C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNEj0tzz
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-862b76e3c8cso730039a34.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 23:22:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796455354; cv=none;
        d=google.com; s=arc-20260327;
        b=crdtQFUmI23hcN+7ECQfmMAGtP1LsihLZayY73SSVLxym8/Pf2BV8LTzEOLEofiujv
         DVLlwjvj/qE3ckwuUFmol47CM+cqoLmIjjKN6RgDlUiGmytIK6215QbS6rEv0Mc4WlWp
         zuKsKiVamwBe4D2V1LAnNQzxyM/YwRF8Iomfn6eDwM8NuBbHGLRNgQQ0QYOcHkudQo14
         BCqMYOqGyLicXGdMbhHl95Xh3G4+pvtshpUsPzjionbX/sZXrxCl6IS5llDDTjIBquRf
         TQNBzPcl5UJsgMzdYgtEWl7KJBZFx7nrlaA6w7B56GeqDKtd5XP2MSRCyXn/K1Tr7naq
         y4TQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=aFki/Xs8zc6pjZD8EvDsWIugsdacPqGS/7sb42N44sY=;
        fh=kzIDIjEdqig7B4l6763t7nsb7JvOoZoEJjV7GyCFHQY=;
        b=V1z++TzexX6ij2T49mXsvV5A6Mme5S6O+yQ/tc5KFXfYlkUP1Az8rVUpCJLTTSn2SW
         oS5zMPTlWeAlP1yo1yIDfeD8zOqJXhVSjBf0fzYZgmjjANlhhfe2FBXpdcWUfNx7C51Y
         Mwrf48Wjt4QrnvV//TmXTwgRxPdUc89iWLnvbA1grr25RwxnXrkgzgDemZs/Cgb6MeIH
         8QOPjtvMfFag8O1yrctgyPMWvK2G5x7vHqj31BSplnvA0VAv222uhVBideEg14p27yPE
         YViIxcNMxpLJWcaAbk1uQ1MgR6GjGpKkSxw7dok14JTSEBRB/nEmgoK4pZxtjw2olVWG
         KFUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455354; x=1797060154; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aFki/Xs8zc6pjZD8EvDsWIugsdacPqGS/7sb42N44sY=;
        b=aNEj0tzz4P82TDKJObXRcReQIZOXzZb9rV/sHRj64P7iI3/0iDoGdQbuzq+ZNautRK
         jHiZ2LJ7X5BNsz+zRRA+IPd2hUsFphog0r/NZcfTw5dRR8uLAWTdzyP5M/ThdMk5bbwr
         3CEgAjPN/18Pptv8JFNShpub7ho/mBPA0hV26ycZU9lBjCYfcFCwLBgJ0+Mr4wEx4ah7
         hPLhosbYxk5mONvdFeuAPR1tV1GV5ybXpzeOxoXZyVBFzp4RxRukwO0AVCHnDlLaqOUg
         WhGgAqFivdUzzq1qlyFUx6OUOZ23s263MnR6ySSlLa2WzFqbdG6yH/BabRvahTUElv1R
         kfQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455354; x=1797060154;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aFki/Xs8zc6pjZD8EvDsWIugsdacPqGS/7sb42N44sY=;
        b=vV5dAyJGbmLCRA/Vv76bD6bLiqyVlV+Wice7igg/OqDUYRBBkI5X2Dwuqt3wHoyWYt
         ETodw/7tCzf7nL33/aYs24j+YZsvI0oJjvrOC5aZDfpIcDUN24lX4Rd3CGN0g2jgMQhQ
         Xdf+F1M1rQXpoV/423qmsPXO51S0rfJxwkNfGGsGoMA0YGZ2JZNcLxYC1sBzRMIPJwQ3
         ZtyCW8fhZraUQRwYaFOiSEwvvLAicKb0JIZVaMl9CglmiDUT3bmpy36N3MGpxY5/I0QF
         j4Jsnyvo4slC+GDYu1apWXjuSwnwlnhUNaEz/EKDQGv0o1zCNdo+YVYfPJIya6ICursf
         nzUA==
X-Gm-Message-State: APuU4Z+LtmDhg7ujKlPJiXRnk67Qvf3E0tQCGVuZ8ttW2xF4FuAys/j+
	K03nPCQSu8RWOXNGcqMJJkpf68jtcBIOF4BWCxfB78jLu02I7eMGVDP/4TwxaV3y20qUwP33IoH
	SNBMfE7Q8hfWVwgChfpAWjCGX5/cpi0U=
X-Gm-Gg: AZFdTZc+9iYINymYwe5kb/r5NIPDM24aQOhQzBEyZEOt3cDmqjFa9a/rASFsQdEwcDF
	+z6Heo8jko0GRIC7sO3/nAkoL1iv5dFTUUqzg/WLlWodqjK0Ey/RhZnM2cdaQv8SvTGqk4a8abr
	RErC4XMxxxhP7iBLhfF5I+3e2Fb7WJX4QnooC/v6yRz4tURH5z/V4d86ns8CZvy9LqoxOSxrv1U
	gqeG+nsO5SqDCxA+c6X8+C0VVAds1HZy+nXNhFTrclAx6p/Yt3XHN5pKnokhHIxQaG+gyd/sSZq
	yeBgQUUTFiVa9SfUzroa53wLy+OoYJ0ALxIheRXssrm3VBtubvq96vDWjw2OHtwrt0FSlwUHlmg
	eqa/Q2fFPWaQZtUreOpuRZeXEaidJfkwIhtFnKhXuYBw4O6Sr6YG2vY7V1jUPFBds76syJzXAam
	tzqr4RPcbxOve42M5HvxAS6SY5m20k2gzW01HF+RGV25ztGbY2174dNxnYg9cFQ4Psgzr5lWHsY
	Ur2dgc/EvsCa36Dlkv9OAGXLzv8TxECrRZBcwDb0/y03fkm0HmpUmLmppgtdhrmU6I1pw==
X-Received: by 2002:a05:6820:c0c3:20b0:71a:fb34:af8e with SMTP id
 006d021491bc7-71bf22d0f65mr3190791eaf.75.1796455354348; Fri, 04 Dec 2026
 23:22:34 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Akash Kumar <meakash7902@gmail.com>
Date: Sat, 5 Dec 2026 12:52:23 +0530
X-Gm-Features: Aa3M54rE3n7PNug8bbSTfbThwhfrsdJ6tDOULh0OBny47LNpjcuyyCLV7Yu0_xo
Message-ID: <CAH7bVTvP_-zAk8EqFXmMV5yvgETeoknBL1PQHktLaxvws3yCOQ@mail.gmail.com>
Subject: [LSF/MM/BPF TOPIC] Intake rules for tool-found bug reports
To: lsf-pc@lists.linux-foundation.org
Cc: bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

Fuzzers and AI tools send maintainers bug reports, and a text report
costs a maintainer much the same time to check, as curl's maintainer
describes it. I ask each subsystem to name its rule: require a
reproducer, accept only senders with a track record or vetting, or close
the channel. The rule itself is not new: the kernel's AI-assistants
document asks for a reproducer, and syzbot holds reports without one in
a moderation queue.

I read 25 public policies, maintainer posts and one vendor write-up on
automated and AI-found reports, December 2024 to November 2026; 9
organisations bear directly on the three rules. The kernel's
AI-assistants document says a report without a reproducer may be
ignored. Node.js sets a HackerOne Signal threshold, curl accepted a
tool-found list through a vetted researcher, and curl later ended its
bug bounty.

In a preliminary first pass on syzbot's public fixed and invalid lists,
which cover a window of recent years, closed BPF bugs with a reproducer
were fixed 249 of 250 times, against 55 of 102 without (99.6% against
53.9%). The BPF counts matched on a repeat.

Most of that gap is probably built into syzbot's labels: nearly all
invalid bugs there have no reproducer (47 of 48 in BPF), and the Repro
column shows the final state, not the state at first report. The data
cannot separate the reproducer from the sender, and syzbot is one
sender. A reproducer also leaves duplicates: in one vendor write-up, 133
of 621 proof-of-concept cases were already reported or fixed. The
write-ups are of problems, bans and policies, so I claim no rate.

1. Does your subsystem use one of these rules, and who chose it?
2. Should BPF hold text-only reports in a moderation queue, as syzbot
   does?
3. Would a reproducer rule hide bug classes such as verifier, race or
   JIT bugs?

I ask for about 10 minutes of data, then discussion, in the BPF track
and joint with FS and MM, since syzbot reports go to those lists too. I
can post the script and tables to this thread.
