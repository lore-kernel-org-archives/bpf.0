Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298648;
	b=wv9xx/PjwhNu/HO9KobC+AL3Ai2TDBI+qSkOHEm0IkXQu0s/3sYYUm7Zgw5fFYbZwli9
	 S3Aj3d64plr8fp6/8+H67u51bpulzJrIUGcfON2Szus7kfzGTLuR1pGOx4gyNYETpa4Yg
	 EfwtmCZ4XWDBzVS0N4GGFGCMJTVBjBh95M6khp7CMLtNnggWPyQjtg+jnhlCSVU/tdZcW
	 zoZXNhcHKX65UvNSnywIBUEsj23eoz3gYXtnczvQeJoZniDMqM/zhM+7Q5eZxdKT6ER7/
	 AboEbOyLYhEXtORFRh3JgPTKkRF4ZbDgMI0T91vhAMYS3ajHzwrX4fTKyL50TgGA4EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=jaeS36fZ7jr6oRIrFMevaICq30rdSXS+/iJ3Z26GEbk=;
	b=adNPKVyQovnsXKGQUW/6gfQX6RxqooM1Kr6hzjhjp2xtDxRHIzfHRAxZ/SdRF5g+rAYk
	 sCKp7mq4WMBeH2JT+iHFeBnzrSmihICTJStgQ3Mxy1DQWyBybBOVidJv6LdTIUt4Vunti
	 79etfcH53C6ZXSCD+2zDL/Ze7T4hX+5vatzS9Os6TJgFKvTJOOsNsQU45l5XH7fNmQCBi
	 kw0WIpChLlSoJ2v5dwSKreJMvLsl2A8TmvUSB6ns2aCJ5XwWvFKp1bhqCYcHKF923i/QD
	 bE39tmGGWQsOKnTec9k5GcJkbcasnTxUz8fStZ0ZgmtnfRX9WbVSSMq9fwuY7iRzYYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gCwQV7Hk;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E258606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 15:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E258606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gCwQV7Hk
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so2393559f8f.3
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 07:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798298646; x=1798903446; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jaeS36fZ7jr6oRIrFMevaICq30rdSXS+/iJ3Z26GEbk=;
        b=gCwQV7Hk2YQb348g2MSwmVlJMRbEoDvQ14dZJ12NTxzGaknuwdVqvyTqKaXvs22tQj
         ZtyNMlbDCWe6TOuroZatYbdFXVj8gyb6meC5j9XUztwI1w5XflymWVKF2c3aC75rdPar
         P7CIf9vmYrcoxt7F4CENg8fhPwtakFbustofE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298646; x=1798903446;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jaeS36fZ7jr6oRIrFMevaICq30rdSXS+/iJ3Z26GEbk=;
        b=oJky2IWEpQ5TUJAnacHMDl3tlP5Wp11LB4gRZ/blXULnmmlJJ+oi7Y6QRtR/0Z9sZy
         5yFaZYSOoOlLMU6KHbGAQL7vH/dhjN9Sn4QoGruMlFz7dxFaBfjnerrKfAOPWiodRSMD
         6kjPv4e1CmqucElSYpVd7XUNcdDRda+J9aaVyXLimZQ6jQZUo72qY0XzLhEkrOxCowd+
         zDZD4vYhDqZzxLFljvQmTcqzNFFPuifW+tmc6mXvryLY4cfz6Kbz07faTF1cWodGFVbr
         Sq0w6ilDxazfEuV4O4dKLDVGUwcqLjpeuWth/7eCqTxs6ioo1igrcdDH4bZ4K0yjVImj
         +WPA==
X-Forwarded-Encrypted: i=1; AL+hErFldHWgY1LVF8tzisEJ8c+ZhpyAOxvSWwstGgKeP36zVYzD2mU2I8fi3KlBKWuM+9g799k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH31vq0usuZAkd1UXYlQbvyHoXFa5+gy+qJO/9s9P5QgYKqvfUo
	dYw4Pb1zDrPKFpktafyLk26/wDCr/tOsnM297Bfk9BfMpKFuHv5abbTDe7FVdvTJeCo=
X-Gm-Gg: AZFdTZegKa3XqhXc4YKYyMdd91Y43X0mE/lzukryZR6SgI3cfj18iSybIQNkf9wVZtm
	7hC16J9NQ/6YVRyev1Ywy45PgxRFXTnXtzcQxe55CrvvgPrWV0NjVheZ7m2JtFqmmKZZbvUAHQl
	au2/tJrFZoaIH6CBnV/kxLvGkr8TZJZ/NHAux1l8P8xy5p/R3RZKHMK5bJouh/24sDavIqD5mfA
	qjPUvLwYLViCWuiI4N2M4+qCIIS3vrFfE31M/O1G1Gvfgkadn71QbbhGcZ0LXNhHmdKOt7/p1Nw
	z7+lqNMM52Bxn3O7Q7bm43a6fI7jklqFplG+26nFyX8r0YloLEzGQZmW9hpoIFpqkuMHW0S6Us/
	Vh3VjvS04YtTcmBze/aMhf6A/b0MvV9wVWarEHyY/m1YJ8CslZxm/kjsMS8KjCEbnkX4hynNWkj
	bdzSxXdPTTsbxQCCd8jk9gzgL+zVKbKoT/8pdoILhi3BfsFO9gdIdU12ts0Sk0iIQbBbjCX2nq8
	au0QNk8ZI8cykdbr3xZt8S8ckp83hg5jwI42VDRWRO0oNM8TtTtpdg3XIEAo+k/JsfKwDNimGVB
	tRxxclnHw/ieH6R6p3J6Cd7/RcM8zM2k83qgWs9mu+CsDjMgcxVWnrYdYFUAJ6/TCbgjCpaVqt6
	XpC4KV3eRppAaKPqUPoZhtqSxbajcvZ6TM2oVDKH2AH+LLQJ8ULK/9f+ofZ3vLUqSnCFmnK+kBD
	dQqXsu8xlsbkUh3qb6fZKskt3U2o+Gsw1vtiynbJXvzg9HSc+YioxEDXhdW2DYHYPLLWjAiFbUZ
	rA4CIJK1Q==
X-Received: by 2002:a05:6000:2489:b0:4ee:48b6:c0b6 with SMTP id ffacd0b85a97d-4effe7bca8fmr24210463f8f.36.1798298645987;
        Sat, 26 Dec 2026 07:24:05 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm36768725f8f.31.2026.12.26.07.24.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:24:05 -0800 (PST)
Date: Sat, 26 Dec 2026 15:24:00 +0000
From: Chris Down <chris@chrisdown.name>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>, bpf@vger.kernel.org,
	linux-mm@kvack.org, Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Federico Di Pierro <nierro92@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	"kees@kernel.org" <kees@kernel.org>, Jann Horn <jannh@google.com>,
	adrian.ratiu@collabora.com
Subject: Re: [PATCHv3 bpf-next 2/8] bpf: Add user memory kfuncs
Message-ID: <ay_cEM8Cbzp4j1ZA@chrisdown.name>
References: <20261105102343.311331-1-jolsa@kernel.org>
 <20261105102343.311331-3-jolsa@kernel.org>
 <af5933f4-4306-41d6-a5de-c78d1aedbf75@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <af5933f4-4306-41d6-a5de-c78d1aedbf75@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi David,

Thanks for copying me in.

David Hildenbrand (Arm) writes:
>NAK to the usage here, please send a patch to remove FOLL_FORCE usage for 7.5.

Yes, agreed. With this a program can overwrite the .text of the process it
runs in even with proc_mem.force_override=never :-(

For context, FOLL_FORCE is evil because it ignores the protections that
userspace chose for its own memory. Or that is, things made read-only on
purpose, like .text and RELRO, can change underneath the process (think
Dirty COW and so on).

More recently, just this merge window d0c30c99c3a9 ("selinux: require
PROCESS__PTRACE for FOLL_FORCE introspection") closed a hole that was used
in a remote Android exploit chain. As such a few of us have been on a bit
of a bent to remove it as widely as possible.

Jiri, I'd provisionally suggest the following:

- Make bpf_copy_to_user() a plain copy_to_user() after a bpf_user_mm_ok()
  check. If we only drop FOLL_FORCE then it's still a remote access, which
  ignores pkeys.
- Reject PROT_EXEC in bpf_user_anon_mmap() for now. Programs will not be
  able to fill an r-x mapping any more, so otherwise people will just ask
  for rwx.

For replacing functions, I think we need to have the code ready before it's
mapped. For example, userspace could put it in a sealed memfd, and
something like the bpf_user_mmap(struct file *, ...) that Andrii mentioned
on v1 could map it rx. How the program should get hold of the file needs a
bit of thought, but.

>Chris has a patch to remove the latter pending. I don't quite care about MIPS.

Tetsuo has now sent the tomoyo one out for 7.5 [1]. MIPS could write to its
own page behind an _install_special_mapping(), like uprobes does for its
XOL area (and Andy kindly suggested that back in 2018 [2]). Then all that's
left outside mm is ptrace, uprobes and /proc/pid/mem, and presumably then
the FOLL_PTRACE rename can go ahead.

Longer term, I also liked your idea from that patch of separate flags for
the access_vm interface. That is, we could move the flag to mm/internal.h
and give the remaining users their own helpers so any new one has to come
through mm.

>Unfortunately Vlasta just flagged this patch to me. Next time when you mess with
>GUP stuff, CC the GUP maintainer directly please. I don't have time to scan
>linux-mm nowadays.

I think probably a good idea to add this for now for mm in MAINTAINERS:

    K:	\bFOLL_FORCE\b

Let me send that now.

Merry Christmas all!

Chris

[0]: https://lore.kernel.org/r/CAEf4BzaAbWxWfjn4u8vieaWzhjE+Af+KV8sLFH9kfgGT5PtAGw@mail.gmail.com
[1]: https://lore.kernel.org/r/52f17d5d-7422-4597-9653-497370255294@I-love.SAKURA.ne.jp
[2]: https://lore.kernel.org/r/CALCETrWaWTupSp6V=XXhvExtFdS6ewx_0A7hiGfStqpeuqZn8g@mail.gmail.com
