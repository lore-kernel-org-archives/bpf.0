Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796455552;
	b=L2gWk5Cq2jJp7ObHHeI6xERUUIPfP0M5JMFG/Gosf3igVEdf3h7tbUIDkCE0Ja6lUm1/
	 QYpZUbO1i2oArR0aeJpcQBtJ4AVeTpS1OruE0duPX2BLPwDLPSqDqhfYqDuttrJJkuwKG
	 xhhZggr2vW04TySLPsBDrWR7ib/xJ0jOUcR1zP5SaSWeWonK8XyvBIi4zriDHVNn4UNlp
	 HXQS3X8UKoFChn/i7bGFbq+aLg1o+MfqnF5dz/rqy/GTcH7sEJPkA5Lu4cZhaH1JKoqVE
	 nzbw2wpO5mpeVa4g1nO5iqfcllU1ohhaqI+g2cmTTAwpSh+hw3ksLL05Vs3BRX7UmFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=ViK5sx1yvjfcib/RuLxmLPPtXBZ/BW1V27HePDbd4y4=;
	b=16BoL5y5nj71/AscImZxv9HvzqyGJb5EBzzo7gnf6xP+qMqAbq8F5FUglJXfg0XvfaxE
	 XauhLYaPlG/7JR99BlO/eidKLjxp3KYWyiUjOxCHqU/RakCbEnMJ1Ee6oFdS8m03/4a2t
	 tq0QAQoNfFpEloiTi/HBJ564GEEN5Pei8VAGlLiH22lIfgj/vHzjRMSJl7DgCjsmdmWAq
	 Yt/AsjEVyn325QpO9HyteXd18AqtFHPz6CzB8QSo88UUClH28ieHOBeyMYv9eY1VoNXaF
	 FXbwuxtA0zwUX8MSTMQtOlER/oae24IKk+oXtOFEqt1ICPGLNU6GfzYbMkDDs4iL7gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JhqysTcq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25F3606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 07:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C25F3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JhqysTcq
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71ad2c6491fso1662868eaf.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 23:25:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796455551; cv=none;
        d=google.com; s=arc-20260327;
        b=ePYBmpWnxjKeO8dfupKHwfyoJaDJfhKmFSo1ViZiaIsHNQ0Bjq2okyrhpJxI8V5Whb
         yrKSsnZZpQjouZhjuC56lDgPwF/LLtOlgpGLDQAZQY6KDEjXKeS7u7bEillLm2yMs6T1
         fjV2Xem/Gza+YAV7Kxxo2WSQgiJS6XkaMb8ICecBgKRGkAkbyTOG6bR6GK8cEgdCYmJ3
         rpWMEnEM7PRU4McYYZVxGwfET+Ide1FhP9Mrd/28vvcEvFg8R4ZAiREN9zCnkRpThWoY
         Nr73FWXcQSq2zMs+rjEOfSJzfIl+L5MLgVJRAEUH2w2ufaXv2yFx0VnGcAqeqUR6Sz83
         A9nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ViK5sx1yvjfcib/RuLxmLPPtXBZ/BW1V27HePDbd4y4=;
        fh=63Ny9ddoZrg67E/5EuWGsZLkSk3Iyfi3cojUlejPCGA=;
        b=W81vq+UY8iKn9F9a2w+6q/Dv7HRXR8U7be7MnDfO3laEnWRjq3m2R3MqgdkVSqXJtb
         NAdzgHJHp5D/KyqkXq5fmSI3pN5WSVdovuSGM3tTVIq0X4ENjwJmpXaMFNfvxA8R8e9W
         LAB7dfosEIlJ9FNwngeD/Lr05stQrMCm/Vfi1T+ukhxrJt8wYR5eLpZX4SwzzyJE9EFd
         paS1VcPm4Km1vKzXM+KCf0oo9YYHonB6rOnWGGySb/0Psleq43fW3MhdIe+QVQdXWBz/
         eCi7M+hU3Eeibd1nfg4No8JFHoZgW/xofeiJhensK1Qkgvrl4CCD7T1QixChUXLxt9ai
         jYkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455551; x=1797060351; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ViK5sx1yvjfcib/RuLxmLPPtXBZ/BW1V27HePDbd4y4=;
        b=JhqysTcqFSGx/+guYKZU0eCL53GEcy7DL2Uxni4H7h39w/mx5UIRWj7xmDgaQL8Tds
         fk5CBhYEX0zPk/lfy80e/XgzZR/lSZpVPyhUUMZkADS+eaWrYaAnRZf+4ubj8eS/aYLn
         9xEZ5zld6K8mUZEegejcvtwTK2YnpjQC6leXgNQc4AbKNf/ugrLvaOj37LVi+YOxMexp
         4IS3osyOH4MpLX90fGe2uUjsmQxSXYteaS1iNlTS8YkbQwm3VbZxZPcfuIGnUmCVzjt2
         wm7+xYLXJCruOmDf3HgBOw4lYMrXPkJ9PrtprR9uXsL1BXTNQ6Bg+N5Rh4Ay1xPh0tWh
         TO3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455551; x=1797060351;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ViK5sx1yvjfcib/RuLxmLPPtXBZ/BW1V27HePDbd4y4=;
        b=dcKUSD7Q/NI5jsjAQeMuzaj8Yf5PTRZ4ZicMfXgWE2FN6EJxYibhyDZDvkdcUVjFYP
         fvOxquBhRI4WRNKa1PrBdnh1j5tbm35rriZ1s5So3E8sWv7BLBK5VDaqFCTs8r3lxSvm
         vb7wDJdA1fgbMhPhvlwP6RDoOHGn6/b5Umk8/T5pKESBWV9Tn13g/dWXEKgRauDWdJ20
         4l0pQk/FDWGZx/JxggHmqApkJWxue7TVpGF/RnWcuQCCp3G+MECUiVLPiR7lZy85Vp2g
         E1DwNbEnxdfT/pjme9jlNqshGGl0Ixv6bwAD36LJDyejCqJfTIc8Aec5X1LWUCPi2g2V
         PHIQ==
X-Gm-Message-State: APuU4Z8FyWKQyzrWNakW99+fZSjdaFGfEYM93ddIeNaCirfcuRIIOzEi
	XvUkN5sr3YW9Dh8i69Dtkrhw8T4B1+/WerRmjiELlc+oQStMB3XXp3SrRA2PCII6jh2iStQn2NW
	Vm2tFjFu46rnW8XICb6UNuiTfMN76UxFyhw==
X-Gm-Gg: AZFdTZdXnaxpt8dU1X22iouaObsjN/ozn8a/e1rvNZm/LPpSSXmJjTqym70oOf+vYCG
	tolXv40Aq7yaPoruVJJ3dIaivgXrYd5z6oKNXH6J18fqR8BGVJ8Mg24Z3zIUy7YBFuX9T/g5nRG
	tVLwM7FL9cCL9MlArEOmCMDe1x1Cvi9UoVvavK4nyhml7SWzrYHxOMC004vb0AhwqUgbqdvtKO4
	K8hjMbZ5N13UDq8o3Pwv2s0desS1KAX7VrA7sw60WsRtPDediZy3Nut/3ULtr7DK86Wru6nkTyo
	v/aXeKD+4m9d0bR5eKx+lB4ovjokZ/UW5ISb6a1DgqFoadfs/Pt9yr657GwWJSDB8Shvp9t/ORV
	jAyKaUbf0ENY9ZWG+GwJAge4vc08f4StnxzKFnAFaN7xJjkSSesU+jrwSJAXU1InPz8kGZYpJ0E
	TDHP9yiKbaCyf/MJU5v9+MDqQnbxNhru2Wi4oBEFDg0C/Yb3RDRe2KaX6nFosiijT2Dt2hbKIc6
	XpgVH0MC/4j0Dr9r6on/tF3NomOkatBdZP4tx35+nmj7aUx6KeitZm79VsNrhAZgAVIWjHpMJSF
	amMdEKi4gRw8d1E=
X-Received: by 2002:a05:6820:151a:b0:715:21d1:b87 with SMTP id
 006d021491bc7-71bf18d0cd5mr2934970eaf.0.1796455550644; Fri, 04 Dec 2026
 23:25:50 -0800 (PST)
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
Date: Sat, 5 Dec 2026 12:55:39 +0530
X-Gm-Features: Aa3M54qXFO2RIlf38dkjUBvzySNRBK_l2SCKUoRc0gmRBu1RzCbXHM-cVuquj3g
Message-ID: <CAH7bVTv-Pa6x_GcTCx8xPOdSg0FX523SVXLiEoKO707L0Ay1fQ@mail.gmail.com>
Subject: [LSF/MM/BPF TOPIC] Verifier headroom per kernel build and compiler
To: lsf-pc@lists.linux-foundation.org
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Reporters say BPF programs near the verifier's 1,000,000
processed-instruction budget load on one kernel build or compiler and
fail on another. I propose a short topic on whether CI, veristat or
bpftool should report headroom, the share of the limit used, per kernel
build and compiler.

The 2025 sessions "Taking BPF programs beyond one-million instructions"
and "In search of a stable BPF verifier" covered the limit and
stable-tree CI. Cilium's complexity suite and veristat's per-program
instruction counts also exist.

I read 28 issue, commit and article pages. Five name an external trigger
such as a compiler bump. Three show one program accepted on one kernel
and rejected on another; none isolates a kernel or compiler cause, and
in one the reporter points to the project's own change. In a preliminary
first pass I filtered 240 GitHub issue-search hits to 66 issues: a regex
found 38 naming a kernel series and 4 naming two or more, a second regex
44 and 8, neither checked by hand. Of 26 kernel commits touching
verifier.c or states.c that mention veristat, 4 carry before/after
tables: 25 rows of at least 1000 instructions, with a median change of
-0.18 percent in processed instructions (range -81 to +13 percent).

The sample holds failures only, so it gives no rate and no safe margin.
Commit authors chose their rows, and project growth explains several
reports.

1. Should veristat or bpftool print processed instructions as a share of
   the limit?
2. Would it help if stable-tree CI of the kind proposed in 2025 also
   loaded shared near-limit programs?
3. What is the smallest set of kernel builds and clang versions a
   project with a near-limit program should load-test, and who keeps
   that list?

Format: a 10 to 15 minute short topic for the BPF track.
