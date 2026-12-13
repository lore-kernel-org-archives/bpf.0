Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198815;
	b=ri/qDir5wO7Nr77dYDTKVt7Qdkr9F0OczJqTj1HGLpkrFkjR6/xi1QmPxY6K4rPoDT9q
	 IEXVq39w4Yeqh9tTBjGPIIImplS3oqqWKF5c/EkqAP7fDZFVzbE+o5Jz93s65yuNaPL6R
	 vYAFv4pfoHYagxGzKs+PQILpxoi3CqDwRlbthqAzKknrEq1O5m3QnWA3yzn3iLES7YDjS
	 Zc/fCobdGnNKi0LIRKbXSyK+us/B4ENMFAtIfHq5LFgvFek0LqcNm2SCdU5VTq36iLuwi
	 YuGL0DouVg1JBG4e8ydFmIpMxWmIK3xSNYY1N6cvw6ZRZAjzrMYsAk1FxnqPOz+eT6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Gji/Gbd9y+RKiUcNl4woM31r9fRcQ8as2/p+LWSygAo=;
	b=5r2KpDzjkgka0Jqxm2CilPiNv7vmBL6o6brd2KEEegsLNcu5xPAIt9rNXqjhapvrig0T
	 C/dE9bAMeIK6zbZY/cXgI8DFakN/HBAI/a65a7q50VGKOi05aqoqV4skHQNXJrGOlJgEr
	 GPqzq/kfeqqAL5jrF6q4oCRIN1ifGWCvCeJ5TO8EoLDvWgiN6tYvhOzYA/Q0YVz1tjroM
	 IiNDV+/ajPMXwjsrCbyj3IrvRKqURvS81P5QKIiqnQlnru6qizl7iUE65dpC28bWbp+YE
	 M6rXiEr5CiRSCzu46GbE0xvZdC5gHJDlc5QgVJbewZ2+4XLhAAoopVek/O3dWya6uQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTDMaY2v;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D44BE606A327
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 21:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D44BE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTDMaY2v
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2045848f8f.3
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 13:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198813; x=1797803613; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gji/Gbd9y+RKiUcNl4woM31r9fRcQ8as2/p+LWSygAo=;
        b=eTDMaY2vZJuWjNcvwyQTkz++a73Pd/meSlI+wXVFo1UzzJBOguoqqzotGUGqFuCw9k
         OIVqK8iR8LaGsOl9Vm7nlwHCBVx+xRS8hZI3T5SGxBOwV6c7B4WgM08ouKS0Rcl1BmfP
         5d1OMwq7KHgu+VMlBdbFI5N9xb+Bf6fNq04136aX5FlBvN318e/9Gab6XmUmdjeT9HB6
         eRjUJINu7eRN6VdAu2J2SXOwDoltUT8Jk7Fn6JBo9EtEignwLQrdAHSHe4Buec8zHd9c
         YGAjqQYZhBdbPa2Ve5YvzsQtP/Z7IGpktrGCftRA16IGfdP75UrBatdfxmQYoJOBARk4
         g0LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198813; x=1797803613;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gji/Gbd9y+RKiUcNl4woM31r9fRcQ8as2/p+LWSygAo=;
        b=x3HFkc+t3q5T+B7RBfU96Geq7VkN+zPnxz7rd+oveH+XqIIf5EpAj8EZQd+giDRQLD
         xOFenhvM6VHq6kthTjC/2ql5LgYeugC90SBdZdG6EA+aklKPKgfQ+8W06724f4F+dmQf
         Y5NF6MBWX/pqbAGPY9eFUxxYSs8VfTDMb8RGQFzBpgE6r6TbQtCBvD3tbyOLWSwUhQ53
         cA07/ZgbnHDw0Sq1HA/f9dl+YAKNxT3vstf4XSRGz6wDVZ0O4KfYeXZ7G8lCNsHAx1lt
         VdReaWlohNOeH+hmVSbmVss1LvlJ7qPnVpJzpq2Np4RqGEJ0ui9W+zVY4Af3oXPxOkWq
         uSrA==
X-Forwarded-Encrypted: i=1; AL+hErFBEI7IWQQDCHS7KtQyuWoQHhZtFvScq9cRBUtva2lTPLo8yOkhE6r3O+uHMpCrwetj7+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLivm5w1VEcStukE5CRbKxFOa8JCIjKZlyOztW4AT4xBHgNUoE
	komR3yy9cDEvlmin1tvbsIVif2rWD82Zgmj8ZIWdj9E7s4xo0smRHT9F
X-Gm-Gg: AZFdTZcCgUGS4MkF5ciI4VskoOCG06vcJph3jK0MzWq3DZ9IgAg2NJo7MiAVqrD1YTt
	ganClnWoNgRsx13AIF6EhsqOt3OEUTIyVVk6SCgpNSI9BUQDBxXDA5UJ1ZnZV38tOyLq9tizzuI
	cynvH4Y18CH0aFIo3IVMwVrsC2y06Gx/8GZCGyG45DGXZ2P7mBXgAPYCnIxs9xAmoyxhPHo4RJm
	ssPwE9E2wOQSZGtiXmgz4LHSsgh0cEJayrquXD2OB2k84uLk/qYyHiE6BmWz15aAFdElj43ePeV
	lSsJ3Zli5j82TSLYxcSzBNoNIWhUI+8ULhI8dkncY2BEEnPMeFsu3uTa/jtpGy68g7HWqd2ax7C
	lT3q/VpzK9ddc3+uElUjKzDDdTzSybqJlUrAOwvxfcErTmnBnSSu0/AHoNteMlW9Qp9twdy6ft4
	SIzToNt3BpAR37YSSyCGqqSxezTDkpG5r7S9CWAqSnWWBC+pE0hnomKDdFFucCuzQr4lLrpZOwL
	eScs7rw0TLAu/gOHhO8fjfTOwXa0K26u81AzXWoOfBsUAbvWB4v2y2S9OxhKYO4CG+jKSQ1zhog
	hsSGtOqJKQLb0bzk
X-Received: by 2002:a05:6000:40c8:b0:4a8:647c:f963 with SMTP id ffacd0b85a97d-4e55a7d9845mr8090129f8f.51.1797198812978;
        Sun, 13 Dec 2026 13:53:32 -0800 (PST)
Received: from krava ([176.74.159.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ca77sm5613347f8f.34.2026.12.13.13.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:53:32 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Sun, 13 Dec 2026 22:53:31 +0100
To: Alan Maguire <almagui@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>, bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	x86@kernel.org, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>
Subject: Re: [PATCH RFC bpf-next 16/31] bpf: Add get_func_arg[_cnt] support
 for kprobe multi inlined functions
Message-ID: <ax8T2-YP9EBihjLL@krava>
References: <20261202123035.10335-1-jolsa@kernel.org>
 <20261202123035.10335-17-jolsa@kernel.org>
 <13a41d3d-7f5d-4779-9093-3c5294acd5ca@kernel.org>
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
In-Reply-To: <13a41d3d-7f5d-4779-9093-3c5294acd5ca@kernel.org>

On Wed, Dec 09, 2026 at 08:58:14AM +0000, Alan Maguire wrote:

SNIP

> > +	/*
> > +	 * The location is BTF_KIND_LOC_PARAM type, its size is the size
> > +	 * of the argument and its flags say how to get the argument value
> > +	 * from the vlen number of 32-bit values that follow.
> > +	 */
> > +	t = btf_type_by_id(site->btf, id);
> > +	p = btf_loc_param(t);
> > +	vlen = btf_type_vlen(t);
> > +	flags = p->flags;
> > +
> > +	/* The value needs to fit in u64. */
> > +	if (t->size > sizeof(u64))
> > +		return -EOPNOTSUPP;
> > +
> > +	/*
> > +	 * The argument is constant, stored in the first value, 64-bit
> > +	 * constant is stored in two values in {lo, hi} order.
> > +	 */
> > +	if (flags & BTF_LOC_PARAM_CONST) {
> > +		val = p->values[0];
> > +		if (vlen > 1)
> > +			val |= (u64)p->values[1] << 32;
> > +		if (flags & BTF_LOC_PARAM_ADDR) {
> > +			/* The address is relative to the kernel image start. */
> > +			if (!site->is_vmlinux)
> > +				return -EOPNOTSUPP;
> 
> should we handle the module case here (relative to module base addr)?

as discussed offline I'll send separate fix for that

> 
> > +			val += (unsigned long)_text;
> > +		} else if (flags & BTF_LOC_PARAM_SIGNED) {
> > +			/* Sign extend the constant from the argument size. */
> > +			val = sign_extend64(val, t->size * 8 - 1);
> > +		}
> > +		*value = val;
> > +		return 0;
> > +	}
> > +
> > +	/*
> > +	 * The rest of the locations is based on register, the first value
> > +	 * is its DWARF number.
> > +	 */
> > +
> > +	/* Value stored in two registers. */
> > +	if (flags == BTF_LOC_PARAM_REG && vlen > 1)
> > +		return -EOPNOTSUPP;
> > +
> > +	/*
> > +	 * Fails for registers we don't have value for, which includes
> > +	 * frame base register (BTF_LOC_PARAM_FBREG).
> > +	 */
> > +	err = regs_get_dwarf_register(regs, p->values[0], &regval);
> > +	if (err)
> > +		return err;
> 
> I wonder if we can do better at location encoding time to remove ambiguities around
> fbreg values by removing them from LOC_PARAM representations, replacing them with
> concrete reg+deref+offset. Something like this might work (doesn't require any changes to BTF):
> 
> for each inline site with fbreg usage in parameters:
> 
> 1. Find the frame base of the enclosing out-of-line function, i.e. the concrete 
>    DW_TAG_subprogram containing the inlined subroutine, not the abstract origin.
>    - If it's a register (Clang: DW_OP_reg6/reg7/reg29), substitute that register directly. No CFI is needed.
>    - If it's DW_OP_call_frame_cfa (GCC), look up the CFI row for pc (libdw already does this: dwarf_getcfi()
>      for .debug_frame or dwarf_getcfi_elf() for .eh_frame), then dwarf_cfi_addrframe(cfi, pc, &frame) and 
>      dwarf_frame_cfa(frame, &ops, &nops). For a normal rule you get back a single DW_OP_bregN off, i.e. CFA = reg N + C.
>      If CFA is a complex expression, fall back to no location (0).
> 2. Fold it in. DW_OP_fbreg X becomes reg N with offset C + X:
>    - A param stored as FBREG | DEREF | OFFSET [FBREG, X] becomes REG | DEREF | OFFSET [N, C+X].
>    - An address-of form, REG | OFFSET without DEREF, is handled the same way.
> 
> Would need to be done at encoding time since that's where we have DWARF+CFI.

seems good, the new version will not read arguments in kernel anymore,
but it will probably be useful for user space, which can't resolve
fbreg on its own

thanks,
jirka
