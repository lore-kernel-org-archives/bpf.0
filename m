Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423231;
	b=o34wpSrA0pOv4w16G0IbPuHp8P7Rpt+8C92T1iyRSXE4L1kjcuArKOagNmQgN3m9KkJP
	 lAl4j/vlWrC2+hbTO6cfWFJ9q2CWHhfSVzi3WWuZNk2itzhs5dutbZclH9uM0dqi3f4Bk
	 dmhl5ZM8X2LuS1PfftJV+GDwXgIsEyW51PMqJ0iLLkUBBMtg0B00heCKhwYKg9iTr1yPo
	 cjJS0ZumpMlAPRiG3dVxdkZj5qgrdutovKVG9Gkb5PoTzWfLlRHsANXopGEF9TYCENwep
	 S8n38PlTXthNJgH29XvlNE16Fib08vrFkM0dr2TKjxiqSnhbhY78jDRMFE9NdyAsWwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BeYgGkG34RAFD7p9U1D0l6cGdIGxx7CyiFfWq5kAl2U=;
	b=geWFYMZjUF0xABeU63sXWHoF60BXHndWDLa2/bENQPzEbPQAYXeJJnvQrZ7VvdcOlxPC
	 hhYa7H2kSGjXz+D1visRc30cocWEiEENgY2wimTSnFWXdyHgoOsSjetkFsmq6iz9aa5qR
	 gVNRXVi7NvZN8v8EJoo9a/MUDo5mGn+qPwFx4nR5j1EOVI0qUBA9rbMORy0rs6Zd8u7+x
	 x3IpfLfSC11hxjMJys2JClpXUif4ouszqfSEF0b98j5p4SOC+az8xyODwUvJFa0UwYfE5
	 YThMigh/5C/ww9YW4oehkb8vpp1FI60zmzcrnEWy/s0ldP2E0ZPNEk6wqRFLJxaUwmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LzxVU2+y;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8157B606A320
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8157B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LzxVU2+y
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so13360225e9.3
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 04:13:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797423230; x=1798028030; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BeYgGkG34RAFD7p9U1D0l6cGdIGxx7CyiFfWq5kAl2U=;
        b=LzxVU2+yr6Mke51BPaZ2WbbQArdSc9THV5SM1iQX4SI2AdZmtwMrqJf55AkUJV6Tt3
         ZY52USS0eg3SpOXAJ1vYwbFStSqYzV0mUSSQzcBbMjRVCPVIVzYPsOI0XkwjpjWUDOFY
         KAjRJWw+CeCY3qWFS9uWRyGJSyytRYF4276Nz1f0j6A5o0JK/KLo94VjbY45AcaMS0lO
         rxHRVbgsWQxgHcW/JlIncxDdJZGKKIJ8b2M/Z+CBwkUOhP05IVLapjsQAsh1O0pptSar
         F3frgVTBvBQQ2i5ea/oVtFflIfdnwJLTpldIzJsQJo20HyStkaLWB/sUoX+5rzeQ1mj3
         MCag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423230; x=1798028030;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BeYgGkG34RAFD7p9U1D0l6cGdIGxx7CyiFfWq5kAl2U=;
        b=QdatHqOWgctCNXkFm6wJZcyNNWH9URn4nyv/CR/F2WHtpn6EW2+Fu+azlq+SJ6uhlB
         0yZFVFhwwe90J3WPyx3ZFXALBP8CTq+8sjG7IiHeyd4ucv0FmCmKs1CjOrYBXzAUZxg6
         MHbJbCeBnYPNPcWQHCBs+jHUARmv1IlBUuPe3HdEICExM1pCDc9c8FJaEpDO3qPIcgVk
         wf8jQIwKdxjXhi22zINRz3tyjQqgOS9h/Mq9q11J7gHZ27XAmgCWKh6RI3O+9uIgLzcV
         Nbk1FjXp15xT7b6ZvoWi7Npckm2KtRyxOAIv2XHKp4UeP80pKR3J38hfsUIoOMLlYQaK
         DY5Q==
X-Forwarded-Encrypted: i=1; AL+hErE5SEQ5xn4R5s3n9WxCTPEiFxeJOk31xcVCUv3PyRkMIuq3t8Rq2fjdF8wlah5/WBLv8zQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtD8KbOg9MHzYiTkCRbeoXNSpd40APX2BlMUgDdHtEz582YD49
	DlEeqlaM1uIUlEeY/CNEQE/crqpKB5hV6NBI8znE/4mpBUFXmUZviJHJML1O60F85UM=
X-Gm-Gg: AZFdTZfyfdaB8CjGyjWT0jR5O4O85f/0u+9CRBiXCYSnb1bHu+klHvf9N3+GN/91yUw
	dLJx/gw3bu/IdsoMDr8l1i0+BNv9wOi/D5ODF1hJ30MQNhaQJ+rsOZVoXToKbc3Nhhwqw377IpS
	AGsFndIoxdLFvo3KeLRX9YxZD4Nutr9fWTm9EmvLwNlyj9EBXgI9rJDflbH17oxyaW9VAOvrUZB
	bdx2PD8jhSTJ0LLo9W3VBGJUE2liw8e1RTjrvnNpnlMWNNNaPnEEtEDHpyQuU55GZS+xg5m2qzI
	eyjqurgVbzHUQNvMA/MGEyJWbij3GCwhAJJJW8lUYdxBCkRzQRU0boS7xRSqzyKHur4lzE9E40c
	xfYfpV6CFNhMbHVTwnzdXRBo6Zi2QOCmVEa0cgKBPu8zQVL39xmxbs4qAz+DtAcKiM72ATSWC0e
	ACVukS1gDJsUfaQFthCA6R3VRxPJVnDvAhyrO96RXeZMNmL4NKraNzgWhL4ExXXAjZsnsPjpoIz
	5qcX7zykXhv1Zibg0YG/VTAz8YyrUS/uYw54oxqVORmcL0q6CI+PuMweXJs8e5dsFYx0YlnXfDJ
	q8q9NTpYqROOnlPjZImQ4sHwvkIuZStlTZiiity1lNXfd1CGLMns/k0sQdoBfjNCgUipP+U1Amy
	fdb5lZK0Yeik=
X-Received: by 2002:a05:600c:6986:b0:4bd:8f32:ac08 with SMTP id 5b1f17b1804b1-4bd936a268dmr38686865e9.6.1797423229811;
        Wed, 16 Dec 2026 04:13:49 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm134189925e9.13.2026.12.16.04.13.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:13:49 -0800 (PST)
Message-ID: <57a08488-c57d-4256-b9f3-9c6049261591@suse.com>
Date: Wed, 16 Dec 2026 13:13:48 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/4] module: Remove BUG_ON() from
 strong_try_module_get()
To: Chris Mason <mason@kernel.org>
Cc: rostedt@goodmis.org, mhiramat@kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
 mathieu.desnoyers@efficios.com, mcgrof@kernel.org, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, jolsa@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208005001.15208-1-mason@kernel.org>
 <20261208005001.15208-2-mason@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261208005001.15208-2-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 10:29 PM, Chris Mason wrote:
> symbol_get() causes a use-after-free if it races with a failed load of
> the symbol's module, and oopses if it races with an unload.
> 
> find_symbol() skips modules in MODULE_STATE_UNFORMED, but free_module()
> can set that state right afterwards. strong_try_module_get() then hits
> its BUG_ON().
> 
> If free_module() sets that state right after the BUG_ON() check,
> try_module_get() only fails if refcnt is 0. After a failed load, refcnt
> is still 1, so symbol_get() succeeds:
> 
>     symbol lookup                 module load
>     =============                 ===========
>                                   mod->init() fails
>                                   mod->state = MODULE_STATE_GOING
>     symbol_get()
>       find_symbol()
>       strong_try_module_get()
>                                   free_module()
>                                     mod->state = MODULE_STATE_UNFORMED
>         try_module_get()
>     use the symbol
>       /* use after free */
> 
> The fix used here is to accept only modules in MODULE_STATE_LIVE.
> 
> Fixes: 944a1fa01266 ("module: don't unlink the module until we've removed all exposure.")
> Signed-off-by: Chris Mason <mason@kernel.org>

Looks ok to me.

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>

As a side note, I think find_symbol() could take a parameter indicating
whether it should consider only MODULE_STATE_LIVE modules or also
MODULE_STATE_COMING ones, which would allow checking earlier if a given
symbol is really available. It seems like only verify_exported_symbols()
needs to consider symbols in MODULE_STATE_COMING modules.

-- 
Cheers,
Petr
