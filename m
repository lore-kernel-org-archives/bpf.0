Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663801;
	b=kHME+e5JgKlNLuPvBWKCkabM/DR3g0qcdFZwr61h41kleOLR9instn1kAxhuhZGYbp47
	 4cviIN3NvgQUHNuCp7A6uvbteJ2041fkFKwmbd9CH+Vo60rIuYfyJhdTaWyA/xYlzanjR
	 NXk79EkSgir4xv5HJ8s3miVQzJr/jVbExk66b5+9JctXaHhwRNF3oHCjVJ5DeOUl/TyWZ
	 dlIaNz2b6yA42pXN1WFQeytObtv/wXDbhCUgDFx8aEiWp9/TfuFL4qHGZz90RAF95nVg6
	 riqpxa0AyuuNcQsfmlKSsOO9WGFC2x2q4mkaKo425hF+lN6NZOcAesXX1jVLat4Io9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1DozRrt5KTHfnnqhDwWTDmqh3QxNOueaSlamS/rGYQE=;
	b=N29zy+LSD4SreS5Eevahdcd53sHUFz9Rza2VcDg6pv7YUYDVZNLxfuO02JDHZXnHSgB2
	 iLkCe4iOzJ2IfuNo7DKdvOk0JPVwlt2XbF6Pr9nj5rlwWD/dpg1aqW6eq5+KczOOkgJtp
	 ZIIm/upSplOaQR/RP9Xba225URkqUAozDOMrEpM9PtnNdlGWmKZGOJOUqhpOk0JoPW+wu
	 Gsz/I9HFm82iH/AaRX9Z3LVo09WlBZ1yxGPguTIloN5ZiWVKluZZq06F+UjlmtIJl8rDO
	 foKlENKLtjpHLetrhusw31rk1j+4Ft964rJc1EDsNiCEgsJjCObRlDbItGs2pSu17gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=laPFY3cE;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CB9606A32D
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 07:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5CB9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=laPFY3cE
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9a35cbfdf68so6471241.1
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 23:03:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797663800; x=1798268600; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1DozRrt5KTHfnnqhDwWTDmqh3QxNOueaSlamS/rGYQE=;
        b=laPFY3cEA/rzRjdN+7eoG2F7F+NcLS9BtXWIecPKWlXT1cwo1hW2LnURpeoe7NNPh+
         k087EqpFZT1jvFV1hhDq4R1uNuCl9SpHyfzh7z8aE1ycBp49YuPvWeiSmqLpZ+NobKZQ
         8i7pJGKgKbMGh1C0liEQAc8tifTZO5172unpp8lFrCAafUqOdDbcLZU5ARx+JfWULiwC
         sdJggrimebY41ovy1s1q07S61YJ65wEAnk08e/hZ/X/CxvtkOB3ROdtlt/e2v2Hmt8+A
         odCH7gBtyzWUnxNkRkGUV7PyvHABY+IltQrXAlEeL49VAz+y4R1grh+IbK0p1kMTvGnt
         ubMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663800; x=1798268600;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1DozRrt5KTHfnnqhDwWTDmqh3QxNOueaSlamS/rGYQE=;
        b=Q2/ti9vDBDQ29VKVbtxDBPUNPaqMfH7O6f8fsnAQF8DgHgG9XL3GWyDUczLPf5JXTS
         BX54PsamVdxUyyFGRY1AEVzuCmuks2pYj3KHDadomT+fTgM0kB0Y6ugCdFouZa00fhIO
         Wvc+TJb9CpjupAtwGEtnLZbXSGvXJjco67juZrp9cFdGpcbwGCygUFS8//QqHYJz6Mbo
         +h675yhex4o/TSXFLrxpeXkqAnAKEXTg5vrlm7dmZJdsU5zbI6y7SQ+pwdd1m+3zwo/z
         fk6zhLTjBwq8OUomdFOIQayNRc9QVLTzNflqK2/0Mx7GxZBgJrZIyXTBwXgRSdlDX+GS
         y8DQ==
X-Gm-Message-State: AB4q+uEliMPltwT8rW3u/MG5+HQIxio7v0/tehiVR+NbKhe7H6oSVR95
	AedOyf+NsIgyfk+tJBwlv1QaNiwhDSUWjb2tXxU5HhyNdO9rJc5cdle30Qj6pg==
X-Gm-Gg: AZFdTZccjEwPlSSmzkyWerB0MjW/KnJxF6oYAPAn3Pt3a6T9QaBLC2SvDcQrd5FvmCV
	AJ4u219rTwT8XJzX6luqiQXuj9+/I6HTSq5pIVXd6HycCAMD4EcsTTWzjM3HlW6BPIztw7DHNFl
	NUPaPoU7Q9d/41+YPAiJeXmSdXADJemVoGdsX9M/WwX1sSukzMK3OSovqBqQp63tCD5XbbpyAwn
	6TxNriV2QlPmhWLjRYn8zwstqaFeq4UFGMqPnFlpon4OiLOcM1OJ8oXqOCLsg5TK4QEXZtkWRWg
	kPxjShDdqVNEQFHtZF/JlF25GWocRdtkVMWRsdonLYt/bzVgd3z3/U+eHWOMejWTJsk2KhGTtDV
	uNKco9zvAwLwzOsJ66itcoCE2aTPEsPJ99vR9iFXU7dNRUcP6AZXIAc+19dvdyWcG831xodLk2v
	l3NvRr/xQN3xcSLtSa7sYqL1KVp3z8JuUta3l0Q4cHdV+YuSRpxoNDLcjeBkDWyCBVghxEtYY7B
	FsVoLRI14wtU9glERyCeJHeEeAEUSCO7POVIE6gagqhDUc+Q0eAH4SOnVQaQpl/BzLfd6WWk3Fb
	bSdo9ZiHJQTSB1PcGKTQteekKZxUP13icKdB94bai66gGYVKZwJExdS4SUJaEC91GJDlWt+rTWm
	W59Wj4dvI2oOAS80ApNnpeBOBvm85pMcAJg3eo/wqGzy5F4UAH8OF3oc=
X-Received: by 2002:a05:6102:941:b0:7dd:7ae2:4566 with SMTP id ada2fe7eead31-7dd93024060mr107112137.10.1797663799476;
        Fri, 18 Dec 2026 23:03:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd901cf7e3sm361020137.0.2026.12.18.23.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:03:18 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 23:03:15 -0800
Message-Id: <DNOIMQQLDK1O.3O9OPKGYI6J6V@gmail.com>
Cc: <bpf@vger.kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <a.s.protopopov@gmail.com>
Subject: Re: [PATCH bpf-next 00/22] resolve_btfids: Untag fmod_ret targets
 that are unsafe to skip
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "David Windsor" <dwindsor@gmail.com>
In-Reply-To: <CAEXv5_hC9XTo-yA+EzHK0s4iq0mAsJERZu_fHOZG1=+9AxQ+8Q@mail.gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com> <CAEXv5_hC9XTo-yA+EzHK0s4iq0mAsJERZu_fHOZG1=+9AxQ+8Q@mail.gmail.com>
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

On Tue, Dec 15, 2026 at 12:12 PM David Windsor <dwindsor@gmail.com> wrote:
> Did some testing of this. Interesting case: ima_collect_measurement() is now a
> valid fmod_ret target, and if we attach there and return -ENOMEM, IMA stops
> measuring all files but still allows reads to succeed.

That's expected. IMA allows the read after a real -ENOMEM too.
When IMA enforces appraisal, process_measurement() returns -EACCES.

> Do we care? If so, perhaps not allow anything in security/ to use
> fmod_ret? Would be an easy way to not have to think about complicated
> security decision stacking etc.

I don't think so. security/ has bugs too. fmod_ret should be able to
keep user space away from them.
If a skip turns a deny into an allow, we can add that function to
fmodret_deny.list, like aa_path_name().
