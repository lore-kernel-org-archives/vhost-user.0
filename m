Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123208;
	b=iBppHlkH4kugguGI1b0pQEAEHqQiDD9XtsODlaPmnpD4mK0KxtLXi96l6cympqoJTtmh
	 Vpad7EkMyPBrJu+oS+85XT+gFpu+5PaklmYiFFOeWEmtjfOeZKIJrfir4SKooBunN9E3R
	 wk5k871lxiVxdqPqv3s1wSCKj0b7GG3Eb2NaZACTpz63mfx1QinIUNvuWkVghaY7jaxK8
	 UvnAENeenSbKHidWkn0I84XeH2Bf5rhvZn9jGu3fKOG8OKjV35cShGoORK0uzk79D1Y4C
	 Jn0grgoyIBBeiXQvPqickDmY0A2Rxr6vUJXYKN3tT2F53R7Ti1LM5wF4b22jXUoUkOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123208;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=lAkAiKshaSTYedzly6+JWIwkcXLWtImi99ybinWeplQ=;
	b=eSUvTVeWkKQX5EDm1zc5ZswZdm0dFoCQ8nBz32V6mXOebAo9D/3t8euLM5m+XBBV+YTg
	 3xRMwMJARazNKsQCdVAtThxkVulEhg3VWe2X6lHc+E0DPib1W24NC2qKrc5U7hAiAezYh
	 +0QNmIKZ/sBlkEVC91+SFbqh7Y4lWwCkOD5t5co5TKfm/T+Yp40Cs1rvmuGTfe3xtOD6I
	 t5ORrhqRHHhjtDsgxp4+yXOjIu3CPT1K/gB2ExK86k0FUsifrXH8jfjj5Ej+J+b47gUCL
	 MbvkVGIqllrtaCLEqxZe4iTvrkrb0ouNFwVpC6fpF0oYZ+/voElwJNU/BFO++aPk79g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LuDf3evQ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C66606A31A
	for <vhost-user@lists.linux.dev>; Tue,  1 Dec 2026 11:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LuDf3evQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796123207;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lAkAiKshaSTYedzly6+JWIwkcXLWtImi99ybinWeplQ=;
	b=LuDf3evQdUGhIicLU65lENVYHaMNwwSDqRg3olvbMsPlfiZS0XhUaJU5ZLhluFaAVg5cnB
	YNtENuMqJQ9nGoDvu4qdd1HnElVY9dfAsJrRxpb/P4JFoEckOu7d6T4VtPx35itXjlrDgS
	6CWABwZNMWynDHLlGfxf2/DbIQDXb9E=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-426-5iH__ZAxMfO813cJVf8TKQ-1; Tue, 1 Dec 2026 11:06:45 +0000
X-MC-Unique: 5iH__ZAxMfO813cJVf8TKQ-1
X-Mimecast-MFC-AGG-ID: 5iH__ZAxMfO813cJVf8TKQ_1796123204
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48fbcf023dcso2028494f8f.2
        for <vhost-user@lists.linux.dev>; Tue, 01 Dec 2026 03:06:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123204; x=1796728004;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lAkAiKshaSTYedzly6+JWIwkcXLWtImi99ybinWeplQ=;
        b=j0F/mrRFiZZSsHLJzhNK2FJEgRKT9zQKzFxncY7Oxy0eqvI00lgVrzTqwEAPNo5WRi
         CfPzQEW3SeS2DzgOBASLlHSWh2VqCXviCeTh79mVoJ8Su+HEP+VnMdVhzhHhhxGiPd/C
         REllWaS4r59OCYYYWPVceWidWxFinnbzCcnkl+IlQKtaSCrijVaxShjVxhH02cSd0++o
         ooiTFUR7O3tZlsz+NImpwaMfXuFrDsK1F2p9wL3Vz2b/l2P8/Y3zmUuofSiOSHt0PNX5
         HaenaG5fxsoto3lirnjjCe8bQqnB1/s5RlcGkdZ8Kxw3EkJnMfODUj7s10MtUnKRF7rq
         WkBg==
X-Forwarded-Encrypted: i=1; AL+hErHS91fhyhCIoVnXnCInePoK5WOFx6o0omQDk0RiUND83J4J3tO0y6aY11J9V9sq+AhIHW7bHG/IRfbM@lists.linux.dev
X-Gm-Message-State: APuU4Z/DSJivXi2HKAbUtLO6DBtO/d/I5NBh8Jl6moG/BlZa5D7UfJQv
	D45wcZswZcIC9niqoLxZz/PcSwb6UGiPBw2fMQ1TEB95tEIsNIfjE9Df6n9wsiTRImHx97TIx06
	utW8njT0VkzakFI2l2s6kYeAM157m+m9J8gOOpnYpQr0YpWLbXJ7vdfop+D17sffs9ZKy2cQ=
X-Gm-Gg: AZFdTZcxYsF17NMCmK8PMv2mkIvtpiQIVFGPht/t2fOa6RRY4c+wOVjQXxgZCozu+yd
	DRA4ivofqy9c+xJZIsj3iP9CEDzUHyd3hlEu8+MUcEB6drlee1B0NV+hKaI7Xd/YTbW8P02C9Gd
	jZZJ3IEYIGKk4OpgsPOM1cKOJVADwos/OoiHhdau+EubYQkw2Geve5mp5EBOlFAriPGA3Fce/sm
	yCbBAQ+l5O1g7wanqihdZ+aXFE+ubNsgWywPatPJOql/KCpRygRjQAL7H+ZEl0+iemVuzySigOz
	A6bVuyaFtDXYPNwV1bSOr74Xjq9IochdA3Q/rquZqrAauVBM1DzRpm9uUfUi4E1OldRg0NF0lBO
	DJWJPHWWeSh62sT2d4+30a/25/KKKCIUznkScq5m2F3hd5P+hG7eSyeIiKqnkMWIqeV84uuvaOI
	0R6TJc0eVsHw+tQg==
X-Received: by 2002:a05:600c:848d:b0:4a5:1cf1:b7bd with SMTP id 5b1f17b1804b1-4bb88810b2dmr710927475e9.16.1796123204142;
        Tue, 01 Dec 2026 03:06:44 -0800 (PST)
X-Received: by 2002:a05:600c:848d:b0:4a5:1cf1:b7bd with SMTP id 5b1f17b1804b1-4bb88810b2dmr710926925e9.16.1796123203524;
        Tue, 01 Dec 2026 03:06:43 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1068862125e9.12.2026.12.01.03.06.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:06:42 -0800 (PST)
Date: Tue, 1 Dec 2026 12:06:35 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: kevinnguyen4221@gmail.com
Cc: qemu-devel@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>, 
	vhost-user@lists.linux.dev
Subject: Re: [PATCH] libvhost-user: fail SET_LOG_BASE if mmap() of the log
 fails
Message-ID: <aw6pMns15KKt31_r@sgarzare-redhat>
References: <20261122-libvhost-user-log-mmap-v1-1-4ccf0773426d@gmail.com>
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261122-libvhost-user-log-mmap-v1-1-4ccf0773426d@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: tHCbGhJ4k7Yh8vnoxtkIbBxz8Fk28_jrNtP1DOcIyr4_1796123204
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sun, Nov 22, 2026 at 12:25:34AM -0600, Kevin Nguyen via B4 Relay wrote:
> From: Kevin Nguyen <kevinnguyen4221@gmail.com>
> 
> If mmap() of the dirty log fd fails, vu_set_log_base_exec() only
> prints an error, then unmaps the previous log, stores MAP_FAILED in
> dev->log_table and replies as if the request succeeded. The next
> request completed with VHOST_F_LOG_ALL set writes through
> (uint8_t *)-1 and the backend crashes with SIGSEGV.
> 
> Leave the existing log untouched and call vu_panic() instead, without
> sending a reply. Setting log_table to NULL would avoid the crash but
> silently stop dirty logging, so a migration could complete with
> missing pages. The SET_LOG_BASE reply has no status field, so dropping
> the connection is the only way to tell the frontend that logging
> failed.
> 
> Also save errno before close(fd), which may clobber it.
> 

Should we add a Fixes tag and CC stable?

> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4793
> Signed-off-by: Kevin Nguyen <kevinnguyen4221@gmail.com>
> ---
>  subprojects/libvhost-user/libvhost-user.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/subprojects/libvhost-user/libvhost-user.c b/subprojects/libvhost-user/libvhost-user.c
> index df21581033..f47612f9e7 100644
> --- a/subprojects/libvhost-user/libvhost-user.c
> +++ b/subprojects/libvhost-user/libvhost-user.c
> @@ -1159,6 +1159,7 @@ vu_set_log_base_exec(VuDev *dev, VhostUserMsg *vmsg)
>      int fd;
>      uint64_t log_mmap_size, log_mmap_offset;
>      void *rc;
> +    int err;
>  
>      if (vmsg->fd_num != 1 ||
>          vmsg->size != sizeof(vmsg->payload.log)) {
> @@ -1174,9 +1175,11 @@ vu_set_log_base_exec(VuDev *dev, VhostUserMsg *vmsg)
>  
>      rc = mmap(0, log_mmap_size, PROT_READ | PROT_WRITE, MAP_SHARED, fd,
>                log_mmap_offset);
> +    err = errno;

nit: I'd avoid the new variable, and just move the close(fd) after the 
if and after the vu_panic() call, but not a strong opinion.

The rest LGTM.

Thanks,
Stefano

>      close(fd);
>      if (rc == MAP_FAILED) {
> -        perror("log mmap error");
> +        vu_panic(dev, "log mmap error: %s", strerror(err));
> +        return false;
>      }
>  
>      if (dev->log_table) {
> 
> ---
> base-commit: 8f66cb79044c370e3813c56ceb7a75a5ca2d0a0e
> change-id: 20261121-libvhost-user-log-mmap-6f24f5fc1aab
> 
> Best regards,
> --  
> Kevin Nguyen <kevinnguyen4221@gmail.com>
> 
> 
