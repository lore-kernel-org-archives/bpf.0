Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995944;
	b=0F25e0jq/pYiNJg1kGpXc+Iw4WWWNwi1ZPdTmwbframvDICUY+EADcfXSj0Gslha0smt
	 3Bg3ArW3UVuuSpFzZSiAPNkMi0tDtaOQclMxjWaEhAy6+7m6s7DFQyJmRNuWUtUKlMqMh
	 UlO5eyTAmRezi2Xs/ytl1eUo3uGTY2LfodZKFV5v073+JMfvtemsC9CwM5zpXsPaS32ZH
	 VWX8eFAeFWEzNTv0EunH1WYo3XzCnONwLYATAOlr9ryVPhssEsSrnHnQ3d+UKRO/UyMtN
	 64SEhXCecFfbJuI+xQ2+AdNJX6gOs0CEmVIF+VlQEjUGkc6adZxti2/KLAqkEIUL/9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RdU90Xbfr5vZGjiD3jQEH8F83VXS4I2aLgBZk4NLb+I=;
	b=mKI/D1GvKz/ibzZzFB+Xznvo0b7SUPkyi0Gkoj1IBgqcSjnT5bqQi1K+TY8yiFseP4uR
	 vzUbMCJeWNskiBHAsrlNJU2WY6pUX/5OnVs1uArbTYgbYFk/8HuPHclBJakDgGjzB/9i6
	 j3OMV8s/rPPuqb71nNHUs8KxiPpyehLwe4YpNJ9N4O7iONoahRin3WvPojMhDhI+nQVBn
	 jyb3p7TzUJgJPt6AbLzDNTP7CnF1QBPcvJRoYGEQ+zs3VxnT3SayHRNsQzf9kN8Dj7rWW
	 uFRePLTmTJLy2nJLD143g+cUX56/HGwSu4+0V++9icRX/08lcXbMUEQWFK6olUVd1CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=KrYGtgYQ;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59115606A682
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 13:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59115606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=KrYGtgYQ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so6452405e9.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 05:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796995943; x=1797600743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RdU90Xbfr5vZGjiD3jQEH8F83VXS4I2aLgBZk4NLb+I=;
        b=KrYGtgYQiDMi8Ut49VDJ3bK80wCNhPH7rg52LM5WyxexQvA0ApNg0MDGmNHw5bOjyZ
         OaH+XIK6vmieMuXtgYZHupnznPIpcC/lClC9WJ/zNTNJgbWPUNOIu05XHg44QTzGGQqj
         e2t2FurEWyEP6hnbjvCwXO5gXyV+FeHjKFDWt5YbFaINSiAzHQPC54jj268A85ymHrwL
         EJDrRDBBZrAcdLj3oITSj1d05991qpK5IBQTrbJtN8t8kUOzmP0Kx9xJzmekw+xGTpwo
         cPbmWI2OrcLbrE54+RyRET9gHbm9P2S8+TC6vxMFossO/2B7GY3W6hd4NAZ8fkQscQvZ
         TAtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995943; x=1797600743;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RdU90Xbfr5vZGjiD3jQEH8F83VXS4I2aLgBZk4NLb+I=;
        b=RHMyAWHzkI1LDKTebG4LTpTZ+YO2LJq0WfdGeffQsp6vL7vHCUIQa3vGTSsRBpXZZL
         GJ0ujfL1Mn+uYveHA5tHJp7rJpG7D2m41Nyi5xHyAW7u0k0XLqHgrX6/n7A6dKvhM07E
         lchB1NcOKW4oMLg0ShS2nXuWVe+ma6LG9nuxR5zuPzeEgIldT3guUxpaEG8inga4hFiF
         jX3/oFIEKbsQPpNObHNtavalpWWm/FufVWiaqVdu5H1lTlNh2/z6R0+xNFQmvAKkAXs2
         A1gb1bkdbFDLQWvPUIkmLgJHOLMtIjDh+r7nyrDJjKNirlzPptUGWyK7A7XUqJHKWkqF
         6qJw==
X-Forwarded-Encrypted: i=1; AL+hErFXpe6BkECtkTO+7rHFecfN++irMgZwXbMam7QY/YLS855XTc8hAJCmNajPD1eSYO1FcfM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VK6J8ZP7P/EWDasWWCpGcuGy0RgU6Z8/xfNYPI8J+2HL6Zf9D
	g5W5yiZHEsH88kYvr3mPOVsPxjwRj7f2o3naYu9EspSPjbzRv4Z2NIDC6Gcd7kR4Dj/81+XGcva
	iCUH7Rpk=
X-Gm-Gg: AZFdTZeL01WreTeI2E7Gh8Of+tGCt0jUOAjiaJechmLBPz2GcbnkMMZzlTEMA4aAQbt
	7t6u58xd1GGq4HTDLDF+/mTy6A+SSOzR2XsZ0MtTvk45AehEvzkZHbTizIG3nc3HOeI5sFd3cXs
	dcKNMyEdknJmOTAU+S5r1bLb4aIa+kiLDjAmntIsfjqqx3LYQp4H0QHw3Kzb8Sf5nVd5c3uTqkB
	S/UIbO0VsVW90jSGWfTI8b7kAmslD2EIhOL+xIGMqX0/sWY5yt4Cxsh53zycQUwBfDHzbqscVq2
	kHmlMWFrfKExPOovllFJhzW6waHXPBOujHurJ0K1sxUFIXc4JgQPNidb4bPSa3L0ne7dC/O31Tc
	W7nyPPEPFnbaOjuVFe6rctPwoxoaYdyFUsjEAdo6ROkmCqFwNnlacyaiFMBtvqD1fB8BjRTVhE1
	FgwxQrE30fFCOZHDom5NrRJ0wCVWAyyrAzBTyIFUgXbOKPzVtU/ObzTJY971EZG79U0Zoa9rqVg
	1V6hfk0Skl/msBcVUolUvNzeV8TSiUDVJPQ/WyOq4TkoWjn6mFMIk7+kQgiKf/W8uLMXd1rT16Z
	FIxeofUW1Eshx2Z8DHkiHfcoGhDYR9Ij7irIfk9S0+bB8KCpN6aXDeQ0g6E=
X-Received: by 2002:a7b:c344:0:b0:4bc:1c8b:64b5 with SMTP id 5b1f17b1804b1-4bc2c04aa10mr27684885e9.3.1796995942766;
        Fri, 11 Dec 2026 05:32:22 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3ea11bea0sm2658986f8f.5.2026.12.11.05.32.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:32:21 -0800 (PST)
Message-ID: <66a51f63-f3e2-4adb-934e-97ea8a86f2ac@blackwall.org>
Date: Fri, 11 Dec 2026 15:32:19 +0200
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
Subject: Re: [PATCH bpf-next 08/15] net: run the legacy XDP program after
 multi links
Content-Language: en-US, bg
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-9-razor@blackwall.org>
 <sashiko-outbox-263486@kernel.org>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <sashiko-outbox-263486@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 15:18, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] net: xdp_mprog_detach_link() retains wrapper when only legacy
>    XDP remains
> - [Medium] net: SKB xdp_mprog wrapper permanently drops xdp_has_frags on
>    legacy prog
> - [Low] bpf: non-standard multi-line comment style in
>    xdp_mprog_snapshot_build()
> --
> 
> commit 92743024c83e2941d1df63f4aceee1107a53cff8
> Author: Nikolay Aleksandrov <razor@blackwall.org>
> 
> net: run the legacy XDP program after multi links
> 
> This commit allows a legacy XDP program to coexist with XDP multi links
> in the same mode by running the legacy program at the tail of the multi
> chain snapshot and keeping the wrapper installed until both are removed.
> 
>> diff --git a/net/core/xdp_mprog.c b/net/core/xdp_mprog.c
>> index bc59e6045b0b3..b03f715746670 100644
>> --- a/net/core/xdp_mprog.c
>> +++ b/net/core/xdp_mprog.c
> 
> [ ... ]
> 
>> @@ -106,6 +109,13 @@ xdp_mprog_snapshot_build(struct xdp_mprog *chain, struct bpf_mprog_entry *entry)
>>   	next->count = 0;
>>   	bpf_mprog_foreach_prog(entry, fp, prog)
>>   		next->progs[next->count++] = prog;
>> +	if (legacy)
>> +		next->progs[next->count++] = legacy;
>> +	/* Preserve legacy verdicts, including an invalid return value that
>> +	 * happens to equal XDP_NEXT
>> +	 */
> 
> [Severity: Low]
> This isn't a bug, but BPF/XDP code uses the multi-line comment style with
> the opening /* on its own line rather than text on the same line.
> 

Both block comment styles are accepted since commit 82b8000c28b5
("net: drop special comment style"), this file follows the style
most of net/core uses.

> [ ... ]
> 
>> @@ -289,9 +304,10 @@ void xdp_mprog_detach_link(struct net_device *dev, struct bpf_xdp_link *link)
>>   					  &link->link, 0, 0, 0)))
>>   		return;
>>   
>> -	empty = !bpf_mprog_total(entry);
>> +	legacy = dev_xdp_prog(dev, mode);
>> +	empty = !bpf_mprog_total(entry) && !legacy;
>>   	if (!empty) {
>> -		next = xdp_mprog_snapshot_build(chain, entry);
>> +		next = xdp_mprog_snapshot_build(chain, entry, legacy);
>>   		xdp_mprog_publish(chain, next);
>>   	}
>>   	chain->entry = entry;
> 
> [Severity: Medium]
> Should xdp_mprog_detach_link() try to reinstall the legacy program directly
> into the driver when the last multi link detaches, rather than keeping
> chain->wrapper installed permanently?
> 
> After a transient multi link attaches and detaches alongside a legacy XDP
> program, every RX packet permanently pays a double BPF_DISPATCHER(xdp)
> dispatch, RCU dereference, and trampoline (or a retpoline indirect call
> plus two discarded sched_clock() calls when bpf_stats_enabled_key is on).
> 
> Because BPF_DISPATCHER(xdp) deduplicates by struct bpf_prog pointer across
> 48 global slots, each retained wrapper holds two slots (chain->wrapper and
> snapshot->image) even when devices share one legacy program, exhausting
> all slots across 24 devices with zero multi links left.
> 
> Eventual legacy teardown also incurs three synchronous RCU grace periods
> under rtnl_lock instead of one.  Trying to reinstall legacy via
> dev_xdp_install() and falling back to the 1-program snapshot only on
> driver error would avoid this regression.
> 

Right, the wrapper was kept so that releasing the last link cannot
fail. I'll reinstall the legacy program directly when the last link
goes and keep the wrapper only if the driver refuses it.

> [Severity: Medium]
> Can detaching the last XDP_MODE_SKB multi link leave a legacy
> xdp_has_frags program permanently without fragment support?
> 
> net/core/xdp_mprog.c:xdp_mprog_install() {
> 	...
> 	chain->wrapper->aux->xdp_has_frags = mode == XDP_MODE_DRV &&
> 					    next->progs[0]->aux->xdp_has_frags;
> 	...
> }
> 
> Once a multi link attaches in XDP_MODE_SKB alongside a legacy
> xdp_has_frags program, chain->wrapper is installed into dev->xdp_prog with
> xdp_has_frags cleared and stays there even after all multi links detach
> (despite generic_xdp_install() being infallible).
> 
> As a result, skb_cow_data_for_xdp() returns -EINVAL and
> netif_skb_check_for_xdp() permanently falls back from skb_pp_cow_data() to
> pskb_expand_head(..., GFP_ATOMIC) plus skb_linearize() on every nonlinear,
> cloned, or short-headroom SKB.
> 
> dev_xdp_sb_prog_count() also sees the wrapper and reports 1, causing
> ethnl_set_rings() to reject ETHTOOL_TCP_DATA_SPLIT_ENABLED even when no
> multi links remain attached.
> 

While multi links exist, generic chains see linear packets by design,
as documented. The lasting effect comes from the retained wrapper.
With the legacy program reinstalled on the last detach, it gets its
fragment support and the header data split check back.


