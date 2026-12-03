Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262621;
	b=u6vAawjCoBcKY47m3UUtcPqq3ecUSApDtBc+22xWeSa43Aary2psAQT0AqZWFxxf9Eh9
	 I7e8KgYcOZAnyvnLMbCPI2LnI1ut4J4kgDeiXfAKOE5GPTvLVVgQG1YnWUC3cmHxYeXXN
	 VC8HiesTxmVTbAqt8x2Aq4DauoA4k27PlpzXzmXCBuUZr8a/+6VaPgbwQPOYofv2mImIl
	 z1GqdQyNZcqEMB5HpTc9e4kg/Gs8uid6Vp0qeMmuz0AY8YsWJIdHyAARdQx77jTXCx1un
	 PaQCQM6+eNqnekSBJguanOrei2Kf+5mE3n1dp99dFcLtAYvwhV9/x2l9Gk91hbWuiyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HH02JO6fVJYaQZ0UK+Xtjbu2ntx7UGaxFh/ZYexmuRg=;
	b=ju/OL8nWVRE4AwTJxEhz/h/BTp0Lo11I5rVqJBJoAyxFT0t5O0x0Mi3KAr2X1QWfPHqL
	 xMzP1sfsJz61vzOeI+35QaYADM3DXuk6o7VeYzEPB1Zba3Mubej0b6p/kqxHKDXqwN0pO
	 nl6FCAZ5fUNMU6j4EM3yQh1+uV6GS0p+HPkN5tsbqYuQX97wtjAc5QnCYoz0myHLMkMan
	 42ez1YLyPbjlcuoHJ/a1L04rGLuBTfjkaX2wAILZ9p6ogajC0jLqP52yetFM8NrHcwI5C
	 ym2p3K1fIH14CE/wWVUfkS0vPx6LtQl1I3c4271+3gPBtYYYZAjpgynapZ4DP6bxkzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eneZvuOQ;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B8C1606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 01:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B8C1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eneZvuOQ
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f037bc348dso107560765ad.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 17:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796262620; x=1796867420; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HH02JO6fVJYaQZ0UK+Xtjbu2ntx7UGaxFh/ZYexmuRg=;
        b=eneZvuOQHHzyIAhTGsy33c8v+dv29LgabUI1q0BigRreGjTcV9P+B+NS2VIIi1IAlL
         B69mPQqwFHLtoIayez5herT5XRiQJvFDrB7NbMdOkAr9yF2r/5exktuY7sl1cz8uvLhr
         kjlDpit1CEj523DfxllP/RRvplCtrdoBWUrTf3ZjCsZN7/6GpOpYqt5juK8TUWOzfzKZ
         IenMT6VcJ0oNcQrMm7Y+IzBpAgNDF1zEVyCe7RCHHGsKe0z1XYJTiADX1RUIgd95w80k
         1faidqarEjOmsZ8IdH/D5efj1GYKJJzThk0lEmw/JnOyP1J9ROAX9eewaoPfqajSkJn7
         28/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262620; x=1796867420;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HH02JO6fVJYaQZ0UK+Xtjbu2ntx7UGaxFh/ZYexmuRg=;
        b=g8rJaAP1x9yNZxu6zY6jK3qGuiIhsLLK9jwCbJNValvGcfmeYiEMRerdHVW7VKO1ys
         nYfqrMWk1V+vI4Tqc0lYRvBJUXezW3wB3zDXxOjR7e64xrvkwEM3lISCgG99pk6dZlpb
         MUPxaodEn1kQWqMXNt3xKDWDdTFULxfpDyeFM9XwO0/HKWtuGZZWL4ZsLgT7J2GmD1OQ
         xhqIwrEtlRVdHUHE4xW62r9Yl2oMDIoNHiko8ZFKbZmC46QGhLZQ/YfQ3Xu0SzTYS/xw
         RdxllRxnuAa3XKkqcD21a+7CxvyHUWXsA4Ff8N+50ix+MPRVK3Izs+6AkBZUUC4sYyMG
         z8CA==
X-Gm-Message-State: APuU4Z9uNlyrC5GvVJfvXE5Vv3/pOg6RIxSSjqR8h1ugvF6iroqrcMBZ
	VZ98AXQl/vQEHKOkqAxeeEy1xHHPZuRw5KUfkL8aFvuayNwfZdeVBseN
X-Gm-Gg: AZFdTZdonOaE4rdWRavN+AVExuamrv7BqegMBL6PYWrNEp6CZL0s2gJr58fqxeTC2Pk
	PNNixabYlY3uI+Uf4vkm09A1GB0LwMtPbVyTHPfz3UYEkvQnOqkAYXrdi7dgRHcX5cVjnKV15HA
	1Bo3pZ/XvSvtHVU2Xe5dcmZ1vZkP3gElduF/bGHc7ogsfs9xfcuhjioVDDthSgIkw3g/v8OE2Xy
	ArDds5accqht1NV9pDxXRhTPUtr0LVXCz1uij8phYWSNhSpoYK39cD9zfvSHME7CDR19MVPiVSw
	kvx04vF9r5MWcZrPN6XGOLZXf4hUkoFP6q0GiOm7pOpskLlYIynukl6To4oMMhEmShWYXwhyJU4
	j7AagJ0HRfTMklo40FW644vrN+H+rhVbWsjEquu4HG3w/SJaWUqkfaFYH4raMlpwlgrw8g5ks9x
	+WjOv7x/dSw06WGHWl4Y9uxjPJu0g0suiAB7R5yCDjV2FiZRVNzEo1LNCVq8JV7rvKZSFBLRiFB
	9lW88IURDiJ49i8k+ilenhY8eko/LdCiIJHQaHrxefFa8DxqwkjnPhGcV9TkAzg5K/cdqOmGUKE
	1LBs9dRWOCfkhZT+6rfcIEyCalkC/BTYpha/nTOAgH6U9j10Qgq7s8Vmmf9k9FQbz3S9KfsL8ZU
	k7lb2KxroOFtAjpQ+1+P3VnDN/T75ulMguw==
X-Received: by 2002:a17:902:fda8:b0:2f1:1420:24d3 with SMTP id d9443c01a7336-2f1142025famr217539125ad.52.1796262620347;
        Wed, 02 Dec 2026 17:50:20 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1f2csm212378275ad.22.2026.12.02.17.50.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:50:19 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:50:19 +0000
Message-Id: <DNAPYFJQ1J08.3UN9PFKUN2OBX@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-trace-kernel@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <x86@kernel.org>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Quentin
 Monnet" <qmo@kernel.org>, "Alan Maguire" <almagui@kernel.org>
Subject: Re: [PATCH RFC bpf-next 05/31] bpf: Add bpf_get_btf_vmlinux_inline
 function
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiri Olsa" <jolsa@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>
In-Reply-To: <20261202123035.10335-6-jolsa@kernel.org>
References: <20261202123035.10335-1-jolsa@kernel.org> <20261202123035.10335-6-jolsa@kernel.org>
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

On Wed, Dec 02, 2026 at 04:30 AM Jiri Olsa <jolsa@kernel.org> wrote:
> +	env->log.level = BPF_LOG_KERNEL;
> +	btf = btf_parse_split(env, "vmlinux.inline", data,
> +			      data_size, vmlinux_btf);

btf_parse_split() does kvmemdup().
That's a 2nd copy of vmlinux.inline and it's never freed.
It was 9.2 Mbytes in Alan's numbers.
The original stays in memory for both =y and =m.
can we parse it in place like btf_parse_base() does ?
